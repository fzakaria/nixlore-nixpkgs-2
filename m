From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Sat, 02 Jan 2021 16:34:10 +0000
Message-ID: <108228.c753494875@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-753494875
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The apparmor service is in use. Does not write an error in the logs.

Disabling apparmor service doesn't fixed error:
```
2021-01-02 19:29:35: netdata INFO  : PLUGINSD[slabinfo] : connected to '/nix/store/xl0n8dqgrqvcr5ypk5n1apdna2q861lh-wrapped-plugins/libexec/netdata/plugins.d/slabinfo.plugin' running on pid 12653
2021-01-02 19:29:35: /nix/store/xl0n8dqgrqvcr5ypk5n1apdna2q861lh-wrapped-plugins/libexec/netdata/plugins.d/slabinfo.plugin ERROR : MAIN : PROCFILE: Cannot open file '/proc/slabinfo'  (errno 13, Permission denied)
2021-01-02 19:29:35: /nix/store/xl0n8dqgrqvcr5ypk5n1apdna2q861lh-wrapped-plugins/libexec/netdata/plugins.d/slabinfo.plugin ERROR : MAIN : 
2021-01-02 19:29:35: netdata INFO  : PLUGINSD[perf] : connected to '/nix/store/xl0n8dqgrqvcr5ypk5n1apdna2q861lh-wrapped-plugins/libexec/netdata/plugins.d/perf.plugin' running on pid 12654<- Cannot open file '/proc/slabinfo
```
Worked with this patch:
```
 pkgs/os-specific/linux/apparmor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 3ce310acf23..64fa92be865 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -14,7 +14,7 @@

 let
   apparmor-series = "2.13";
-  apparmor-patchver = "6";
+  apparmor-patchver = "5";
   apparmor-version = apparmor-series + "." + apparmor-patchver;

   apparmor-meta = component: with stdenv.lib; {
@@ -27,7 +27,7 @@ let

   apparmor-sources = fetchurl {
     url = "https://launchpad.net/apparmor/${apparmor-series}/${apparmor-version}/+download/apparmor-${apparmor-version}.tar.gz";
-    sha256 = "13xshy7905d9q9n8d8i0jmdi9m36wr525g4wlsp8k21n7yvvh9j4";
+    sha256 = "05x7r99k00r97v1cq2f711lv6yqzhbl8zp1i1c7kxra4v0a2lzk3";
   };

   prePatchCommon = ''

```
