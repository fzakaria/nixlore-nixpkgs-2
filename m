From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Fri, 12 Nov 2021 01:44:28 +0000
Message-ID: <145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes https://github.com/NixOS/nixpkgs/issues/145286

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested, as applicable (see below)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`) (N/A)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Test procedure (on staging this time)
```console
$ cat > config.nix <<'EOF'
> {
>   config = {
>     krb5.enable = true;
>     security = {
>       apparmor.enable = true;
>       pam = {
>         enableEcryptfs = true;
>         enableSSHAgentAuth = true;
>         makeHomeDir.skelDirectory = true;
>       };
>     };
>     services.sssd.enable = true;
>     users.motd = "";
>     virtualisation.lxc.lxcfs.enable = true;
>   };
> }
> EOF
$ git checkout upstream/staging
[…]
$ git show --oneline
22a4fcfd4e8 (HEAD, upstream/staging) Merge pull request #145239 from Stunkymonkey/development-pname-version-1
$ cat "$(nix-build nixos --include nixos-config=config.nix --attr 'config.environment.etc."pam.d/xlock".source')" > ~/xlock.pam.orig
[…]
$ git checkout refactor/avoid-extra-empty-lines-in-etc-pamd-files
$ git rev-list --count HEAD ^upstream/staging
1
$ cat "$(nix-build nixos --include nixos-config=config.nix --attr 'config.environment.etc."pam.d/xlock".source')" > ~/xlock.pam.new
[…]
$ diff --ignore-blank-lines ~/xlock.pam.{orig,new} && echo 'No difference'
No difference
$ cat ~/xlock.pam.new
# Account management.
account required pam_unix.so
account sufficient /nix/store/xk2wjp29yhbwm3s2zs7bay518pmjz1pc-sssd-2.6.0/lib/security/pam_sss.so
account sufficient /nix/store/jpd67ssw170d4cw3gwg3crx4a50srvq5-pam-krb5-4.10/lib/security/pam_krb5.so

# Authentication management.
auth required pam_unix.so   likeauth
auth optional /nix/store/1gb81pi3dv937vqgd5vh2rppbi356cmi-ecryptfs-111/lib/security/pam_ecryptfs.so unwrap
auth sufficient pam_unix.so   likeauth try_first_pass
auth sufficient /nix/store/xk2wjp29yhbwm3s2zs7bay518pmjz1pc-sssd-2.6.0/lib/security/pam_sss.so use_first_pass
auth [default=ignore success=1 service_err=reset] /nix/store/jpd67ssw170d4cw3gwg3crx4a50srvq5-pam-krb5-4.10/lib/security/pam_krb5.so use_first_pass
auth [default=die success=done] /nix/store/gdj3886xf3wrmbpjq3xb0qa4nnvib7fp-pam_ccreds-10/lib/security/pam_ccreds.so action=validate use_first_pass
auth sufficient /nix/store/gdj3886xf3wrmbpjq3xb0qa4nnvib7fp-pam_ccreds-10/lib/security/pam_ccreds.so action=store use_first_pass
auth required pam_deny.so

# Password management.
password sufficient pam_unix.so nullok sha512
password optional /nix/store/1gb81pi3dv937vqgd5vh2rppbi356cmi-ecryptfs-111/lib/security/pam_ecryptfs.so
password sufficient /nix/store/xk2wjp29yhbwm3s2zs7bay518pmjz1pc-sssd-2.6.0/lib/security/pam_sss.so use_authtok
password sufficient /nix/store/jpd67ssw170d4cw3gwg3crx4a50srvq5-pam-krb5-4.10/lib/security/pam_krb5.so use_first_pass

# Session management.
session required pam_env.so conffile=/etc/pam/environment readenv=0
session required pam_unix.so
session optional /nix/store/1gb81pi3dv937vqgd5vh2rppbi356cmi-ecryptfs-111/lib/security/pam_ecryptfs.so
session optional /nix/store/xk2wjp29yhbwm3s2zs7bay518pmjz1pc-sssd-2.6.0/lib/security/pam_sss.so
session optional /nix/store/jpd67ssw170d4cw3gwg3crx4a50srvq5-pam-krb5-4.10/lib/security/pam_krb5.so
session optional /nix/store/v9cwqh3r09400pyilq722320rkx0w94x-lxc-4.0.11/lib/security/pam_cgfs.so -c all
```
Caveat: The tests above are not exhaustive - some options are mutually exclusive and some options should be passed to pam.nix rather than in config.nix. Hopefully the above will make it easy for anyone to test their favourite PAM section :)

In summary, this gets rid of a bunch of (all?) the unnecessary empty lines in /etc/pam.d files, while keeping the empty lines between sections of the file and seemingly keeping the structure of each of the entries.

@ttuegel, @bjornfor.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145574
base-commit: e2c7d2b885a3be8392f385eb5d31170b0cfdce9f
