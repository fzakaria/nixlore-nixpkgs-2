From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Fri, 29 May 2020 15:34:49 +0000
Message-ID: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The change fixes #88817 and can be separated into following tasks:

## Encourage usage of encrypted connections for outgoing traffic
This was done by configuring a trust store and enabling opportunistic usage of tls for outgoing traffic.

## Depreaction of old configuration

## Removed client certificate configuration on server certificate configuration
Previously the ssl certificate and key were used for smtpd (incoming mail) and for smtp (ougoing) mail.
Using a certifcate for outgoing mail traffic is quite uncommon and most likely not wanted when setting `sslCert`. The postfix documentation request to configure certificates for outgoing traffic only when you "must present client TLS certificates".

`smtpd_tls_chain_files` was used in favour of `smtpd_tls_cert` and `smtpd_tls_key` since this is the postfix recommended configuration since `3.4`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
 ✘ asbachb@nixos  ~/dev/src/nix/nixpkgs   88817-postfix-tls-certs  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/gwhk0z7brxyl0sn8gl44rlsyf0n1xhx9-nixpkgs-review-2.3.1
copying path '/nix/store/gwhk0z7brxyl0sn8gl44rlsyf0n1xhx9-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 2001, done.
remote: Counting objects: 100% (2001/2001), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 4252 (delta 1997), reused 1998 (delta 1997), pack-reused 2251
Receiving objects: 100% (4252/4252), 1.54 MiB | 2.94 MiB/s, done.
Resolving deltas: 100% (3039/3039), completed with 762 local objects.
From https://github.com/NixOS/nixpkgs
   4c1bab50578..3bc5b8593be  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-f9a73e18aea3270837649f0853d103b90eee0454-dirty/nixpkgs 3bc5b8593be638dd9fc7d0f427eccdb2a6c8485b
Preparing worktree (detached HEAD 3bc5b8593be)
Updating files: 100% (21804/21804), done.
HEAD is now at 3bc5b8593be gpsd: clarify license
$ nix-env -f /home/asbachb/.cache/nixpkgs-review/rev-f9a73e18aea3270837649f0853d103b90eee0454-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
`May 29 16:55:54 nixos postfix/smtp[123634]: Trusted TLS connection established to gmail-smtp-in.l.google.com[2a00:1450:400c:c00::1b]:25: TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits) key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256`
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89178
base-commit: 1cb40bdf086bb80bfd53199559d3e734458c3807
