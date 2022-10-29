From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL 3 planned critical bugfix coming Tuesday (2022-11-01)
Date: Sat, 29 Oct 2022 18:09:50 +0000
Message-ID: <198505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198505
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenSSL project [announced](https://mta.openssl.org/pipermail/openssl-announce/2022-October/000238.html) that on the coming Tuesday, **2022-11-01**, 13:00-17:00 UTC, the project will publish a bugfix (version 3.0.7) of "CRITICAL" severity (**edit:** the severity was [downgraded](https://www.openssl.org/blog/blog/2022/11/01/email-address-overflows/) to "High"). According to [their policy](https://www.openssl.org/policies/general/security-policy.html) "CRITICAL" means:

> This affects common configurations and which are also likely to be exploitable. Examples include significant disclosure of the contents of server memory (potentially revealing user details), vulnerabilities which can be easily exploited remotely to compromise server private keys or where remote code execution is considered likely in common situations. These issues will be kept private and will trigger a new release of all supported versions. We will attempt to address these as soon as possible.

It apparently affects only the OpenSSL version 3 series; the OpenSSL 1.1 series is not affected (stated e.g. [here](https://www.globalsign.com/en/blog/urgent-patch-openssl-november-1-avoid-critical-security-vulnerability)).

This issue is to track that NixOS is ready to make this update quickly following the release, especially if it is "any server using OpenSSL can be remote exploited" style critical.

## NixOS/nixpkgs impact

I've done some basic impact analysis:

* nixpkgs `master` and `nixos-unstable` switched the default to `openssl = openssl_3;` in commit 0565276a075531b6dad21171de459473dd5e6a27.
  So this update should be critical for all `nixos-unstable` users.
* `nixos-22.05` (I checked commit 7269939a5d5610f2eec933607dc4d646394b29b8):
  Apparently only `nginxStable` and `nginxMainline` use `openssl_3`:
  ```sh
  % git grep -B2 'openssl = openssl_3' origin/nixos-22.05 
  origin/nixos-22.05:pkgs/top-level/all-packages.nix-  nginxStable = callPackage ../servers/http/nginx/stable.nix {
  origin/nixos-22.05:pkgs/top-level/all-packages.nix-    zlib = zlib-ng.override { withZlibCompat = true; };
  origin/nixos-22.05:pkgs/top-level/all-packages.nix:    openssl = openssl_3;
  --
  origin/nixos-22.05:pkgs/top-level/all-packages.nix-  nginxMainline = callPackage ../servers/http/nginx/mainline.nix {
  origin/nixos-22.05:pkgs/top-level/all-packages.nix-    zlib = zlib-ng.override { withZlibCompat = true; };
  origin/nixos-22.05:pkgs/top-level/all-packages.nix:    openssl = openssl_3;
  ```
  So I guess this update is critical for nginx users on 22.05.
* `nixos-21.11` (I checked commit eabc38219184cc3e04a974fe31857d8e0eac098d):
  Apparently only `nginxMainline` uses `openssl_3` ([introducing commit](https://github.com/NixOS/nixpkgs/commit/ffa6cb97ff76a25489e83ba409e4a0c7dbbfd93c)):
  ```sh
  % git grep -B2 'openssl = openssl_3' origin/nixos-21.11
  origin/nixos-21.11:pkgs/servers/http/nginx/mainline.nix-{ callPackage, openssl_3_0, ... }@args:
  origin/nixos-21.11:pkgs/servers/http/nginx/mainline.nix-
  origin/nixos-21.11:pkgs/servers/http/nginx/mainline.nix:callPackage ./generic.nix (args // { openssl = openssl_3_0; }) {
  ```
  So I guess this update is critical for `nginxMainline` (`1.21.4` on that commit) users on 21.11, not `nginxStable` users on 21.11.
* `nginx = nginxStable;` is the default on all mentioned branches.

This means that for the current NixOS release (22.05), `nginx` should be the only impacted service available in NixOS if default versions are used.

---

CC @NixOS/security-notifications, `nginx` maintainers @thoughtpolice @raskin @fpletz @globin @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198505
