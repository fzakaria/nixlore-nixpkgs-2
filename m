From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Security: please update connman to 1.39 or apply patches to fix CVE-2021-26675, CVE-2021-26676
Date: Mon, 08 Feb 2021 18:17:48 +0000
Message-ID: <112420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112420
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

See https://seclists.org/oss-sec/2021/q1/118

> Tesla has reported a remote (adjacent network) code execution flaw in
connman, a lightweight network manager, to our SUSE colleage and
connman upstream maintainer Daniel Wagner,
>
> https://git.kernel.org/pub/scm/network/connman/connman.git/
>
> https://git.kernel.org/pub/scm/network/connman/connman.git/commit/?id=e4079a20f617a4b076af503f6e4e8b0304c9f2cb
>
> Mitre has assigned CVE-2021-26675.
>
> The commit fixes a stack buffer overflow that can be used to execute code by network adjacent attackers.
>
> https://git.kernel.org/pub/scm/network/connman/connman.git/commit/?id=a74524b3e3fad81b0fd1084ffdf9f2ea469cd9b1
> https://git.kernel.org/pub/scm/network/connman/connman.git/commit/?id=58d397ba74873384aee449690a9070bacd5676fa
>
> Mitre has assigned CVE-2021-26676
>
> Remote stack information leak which can be used to help execute CVE-2021-26675 reliably.

**Patches**

Happy to submit a PR with either patches or updated version. I believe this should go in the 20.09 branch too, but I'm unsure about the PR process for that.

Not sure whether it's worth updating to [1.39 (that has just been released)](https://git.kernel.org/pub/scm/network/connman/connman.git/commit/?id=47bd7ab21bfbe115ca4a10b9b96bdbfeb6c35bff).

FYI the changelog for v.39 says
```
ver 1.39:
	Fix issue with scanning state synchronization and iwd.
	Fix issue with invalid key with 4-way handshake offloading.
	Fix issue with DNS proxy length checks to prevent buffer overflow.
	Fix issue with DHCP leaking stack data via uninitialized variable.
```
I have an overlay where the patches apply cleanly.
``` nix
 nixpkgs.overlays = with builtins; [

    (self: super: { connman = super.connman.overrideAttrs (oldAttrs: {
                      patches = [
                        (fetchurl {
                          # CVE-2021-26676 (can be used to help execute
                          # CVE-2021-26675 reliably) - gdhcp: Avoid reading
                          # invalid data in dhcp_get_option
                          url = "https://git.kernel.org/pub/scm/network/connman/connman.git/patch/?id=58d397ba74873384aee449690a9070bacd5676fa";
                          sha256 = "1l646mpr2d27k55xxxxklp38blwj1ln68zqcrlpjzi05f6fzdp0q";})

                        (fetchurl {
                          # CVE-2021-26676 (can be used to help execute
                          # CVE-2021-26675 reliably) - gdhcp: Avoid leaking
                          # stack data via unitiialized variable
                          url = "https://git.kernel.org/pub/scm/network/connman/connman.git/patch/?id=a74524b3e3fad81b0fd1084ffdf9f2ea469cd9b1";
                          sha256 = "0dlaqmc4bqk98f3lp70rzaj08nz96z5wm9bsh508y44p9m2n1ldh";})

                        (fetchurl {
                          # CVE-2021-26675 (fixes a stack buffer overflow that
                          # can be used to execute code by network adjacent
                          # attackers) - dnsproxy: Add length checks to prevent
                          # buffer overflow
                          url = "https://git.kernel.org/pub/scm/network/connman/connman.git/patch/?id=e4079a20f617a4b076af503f6e4e8b0304c9f2cb";
                          sha256 = "1b4gnf703g3kc1xv3pmhxi7zknrpklaysjxhaylpb89vjfjrq45v";})
                      ];
                    });
                  })
]
```
**Notify maintainers**

@matejc

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.92-hardened1, NixOS, 20.09.2718.e4adbfbab8a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2996.002c001ab6f"`
 - channels(user): `"unstable-21.03pre267299.5ff6700bb82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - connman
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112420
