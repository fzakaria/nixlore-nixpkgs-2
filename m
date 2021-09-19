From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-plugins: use runCommandLocal instead of mkDerivation
Date: Sun, 19 Sep 2021 23:09:25 +0000
Message-ID: <134899.rc711817960@nixpkgs.nixlore.dev>
In-Reply-To: <134899.rc711817021@nixpkgs.nixlore.dev>
References: <134899@nixpkgs.nixlore.dev> <134899.rc711817021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134899#discussion_r711817960
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix b/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
> @@ -1,20 +1,15 @@
> [...]
>  
> -plugins:
> -
> -stdenv.mkDerivation {
> -  inherit bitlbee plugins;
> -  name = "bitlbee-plugins";
> +plugins: runCommandLocal "bitlbee-plugins"
> +{

good idea. should be now as expected.
