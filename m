From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Mon, 02 Oct 2023 14:15:50 +0000
Message-ID: <245433.rc1342752276@nixpkgs.nixlore.dev>
In-Reply-To: <245433.rc1330302943@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.rc1330302943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1342752276
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
> @@ -86,8 +87,15 @@ let
>          --replace "\"./\"" "\"$out/bin/\""
>      '';
>  
> -    # https://github.com/TES3MP/openmw-tes3mp/issues/552
> -    patches = oldAttrs.patches ++ [ ./tes3mp.patch ];
> +    patches = [
> +      (fetchpatch {
> +        url = "https://gitlab.com/OpenMW/openmw/-/merge_requests/1239.diff";

Makes sense. I updated it.
