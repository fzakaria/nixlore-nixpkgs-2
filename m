From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Sat, 11 Sep 2021 14:43:19 +0000
Message-ID: <137133.rc706621357@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc706613345@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc706613345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r706621357
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +# You only need this if you wish to show WiFi QR codes in terminal
> +, useQrencode ? true
> +, qrencode
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

I would then also need to change the following, is this preferable?

```diff
@@ -41,7 +39,7 @@ stdenv.mkDerivation rec {

   dontBuild = true;

-  installPhase = let
+  installPhase = with lib; let
       binPath = makeBinPath ([ procps iproute2 getopt bash dnsmasq
         iptables coreutils which flock gnugrep gnused gawk ]
         ++ optional useNetworkManager                          networkmanager
@@ -57,7 +55,7 @@ stdenv.mkDerivation rec {
       makeWrapper $out/.bin-wrapped/lnxrouter $out/bin/lnxrouter --prefix PATH : ${binPath}
     '';

-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/garywill/linux-router";
     description = "Set Linux as router / Wifi hotspot / proxy in one command";
     longDescription = ''
```
