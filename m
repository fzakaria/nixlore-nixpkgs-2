From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 22:19:08 +0000
Message-ID: <162121.rc816294167@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.23554630946f@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.23554630946f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r816294167
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -556,6 +556,11 @@ in rec {
>      };
>    };
>  
> +  tmux-thumbs = pkgs.callPackage ./tmux-thumbs {
> +    inherit lib mkTmuxPlugin fetchFromGitHub;
> +    inherit (pkgs.thumbs);

```suggestion
    inherit mkTmuxPlugin;
```
There is no need to explicitly supply these inputs as they would be auto filled by callPackage
