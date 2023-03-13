From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 15:53:14 +0000
Message-ID: <219548.rc1134207914@nixpkgs.nixlore.dev>
In-Reply-To: <219548.patch.00398e923cef@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev> <219548.patch.00398e923cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#discussion_r1134207914
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -73,8 +86,20 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
> +  postUnpack = ''
> +    rm -rf source/subprojects/vkroots
> +    mkdir source/subprojects/vkroots
> +    ln -s ${vkroots}/* source/subprojects/vkroots
> +    chmod -R +r+w source/subprojects/vkroots
> +    chown -R $USER: source/subprojects/vkroots

```suggestion
    ln -s ${vkroots}/* source/subprojects/vkroots
    chmod -R +r+w source/subprojects/vkroots
    chown -R $USER: source/subprojects/vkroots
```
Why not copy? Copy seems more straight forward.
