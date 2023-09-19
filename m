From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Tue, 19 Sep 2023 15:14:53 +0000
Message-ID: <245433.rc1330302943@nixpkgs.nixlore.dev>
In-Reply-To: <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1330302943
X-GitHub-Login: azahi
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

It's better to get a fixed commit in case MR contents are changed.

```suggestion
        url = "https://gitlab.com/OpenMW/openmw/-/commit/98a7d90ee258ceef9c70b0b2955d0458ec46f048.patch";
```
