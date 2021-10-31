From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc-scripts: 2021-03-21 -> 20210402
Date: Sun, 31 Oct 2021 14:39:15 +0000
Message-ID: <143302.r793716086@nixpkgs.nixlore.dev>
In-Reply-To: <143302@nixpkgs.nixlore.dev>
References: <143302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143302#pullrequestreview-793716086
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This commit does not change the `src.rev` of the package, and presumably the `sha256` is the same just encoded in base64 rather than base36.  At any rate, the built paths are functionally identical:

```
$ diff -urs /nix/store/bpawxawmgm38szf9jvg44192hgwfr38v-vpnc-scripts-unstable-2021-03-21 /nix/store/25mi1m2qbanhm3davlyfnfsn3b8v8b0k-vpnc-scripts-unstable-20210402/
diff -urs /nix/store/bpawxawmgm38szf9jvg44192hgwfr38v-vpnc-scripts-unstable-2021-03-21/bin/vpnc-script /nix/store/25mi1m2qbanhm3davlyfnfsn3b8v8b0k-vpnc-scripts-unstable-20210402/bin/vpnc-script
--- /nix/store/bpawxawmgm38szf9jvg44192hgwfr38v-vpnc-scripts-unstable-2021-03-21/bin/vpnc-script        1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/25mi1m2qbanhm3davlyfnfsn3b8v8b0k-vpnc-scripts-unstable-20210402/bin/vpnc-script  1969-12-31 19:00:01.000000000 -0500
@@ -1,3 +1,3 @@
 #! /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash -e
 export PATH='/nix/store/dvpq8d2h53p6m42fcx1v6kpynzn32lr6-net-tools-2.10/bin:/nix/store/31pkw5yi08fj4l0glzvpf1cp4ywkxh86-gawk-5.1.0/bin:/nix/store/xyn0240zrpprnspg3n0fi8c8aw5bq0mr-coreutils-8.32/bin:/nix/store/xxgddhdi57bbgd1yxza44plq6krjmiz1-gnugrep-3.6/bin:/nix/store/blyh6m2af1y127d33m2ck6vjmwvvikv5-openresolv-3.12.0/bin:/nix/store/dafg26wm3f98kva3aqlp5y3v0xxcssl1-iproute2-5.14.0/bin'${PATH:+':'}$PATH
-exec -a "$0" "/nix/store/bpawxawmgm38szf9jvg44192hgwfr38v-vpnc-scripts-unstable-2021-03-21/bin/.vpnc-script-wrapped"  "$@"
+exec -a "$0" "/nix/store/25mi1m2qbanhm3davlyfnfsn3b8v8b0k-vpnc-scripts-unstable-20210402/bin/.vpnc-script-wrapped"  "$@"
Files /nix/store/bpawxawmgm38szf9jvg44192hgwfr38v-vpnc-scripts-unstable-2021-03-21/bin/.vpnc-script-wrapped and /nix/store/25mi1m2qbanhm3davlyfnfsn3b8v8b0k-vpnc-scripts-unstable-20210402/bin/.vpnc-script-wrapped are identical
```
