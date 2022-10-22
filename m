From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: fix wayland build
Date: Sat, 22 Oct 2022 04:12:50 +0000
Message-ID: <196897.rc1002326308@nixpkgs.nixlore.dev>
In-Reply-To: <196897.patch.2a39991e326e@nixpkgs.nixlore.dev>
References: <196897@nixpkgs.nixlore.dev> <196897.patch.2a39991e326e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196897#discussion_r1002326308
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -26,21 +26,21 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ git ];
>  
> -  buildInputs =  [
> +  buildInputs =  if !waylandSupport then [

You should write this in the form `if FLAG then EXP1 else EXP2`, and not `if !FLAG then EXP2 else EXP1`.
