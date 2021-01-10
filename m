From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-code: only extract the variable font
Date: Sun, 10 Jan 2021 06:02:00 +0000
Message-ID: <108913.rc554516955@nixpkgs.nixlore.dev>
In-Reply-To: <108913.patch.924fb92c5a37@nixpkgs.nixlore.dev>
References: <108913@nixpkgs.nixlore.dev> <108913.patch.924fb92c5a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108913#discussion_r554516955
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
> @@ -2,17 +2,19 @@
> [...]
>    postFetch = ''
>      mkdir -p $out/share/fonts
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +    unzip -j $downloadedFile '*-VF.ttf' -d $out/share/fonts/truetype
>    '';
>  
> -  sha256 = "16v62wj872ba4w7qxn4l6zjgqh7lrpwh1xax1bp1x9dpz08mnq06";
> +  sha256 = "1wbfjgvr9m5azl5w49y0hpqzgcraw6spd1wnxgxlzfx57x6gcw0k";

Your statement

> it shares the same SHA256 hash.

appears to be false. I think this means you can drop the `packageRevision` part.
