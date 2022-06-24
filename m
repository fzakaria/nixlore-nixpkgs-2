From: "alexghr" <alexghr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Fri, 24 Jun 2022 13:54:00 +0000
Message-ID: <176066.rc906087752@nixpkgs.nixlore.dev>
In-Reply-To: <176066.rc904902839@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.rc904902839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r906087752
X-GitHub-Login: alexghr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  
>  let
> -  version = "1.5.2";
> +  version = "1.5.3";
>  in
>  fetchzip {
>    name = "victor-mono-${version}";
> +  stripRoot = false;

It is necessary, the newer `fetchzip` assumes the archive contains a single directory when `stripRoot == true` (which is the default) and tries to move all of that folder's contents to `$out`. If there's more than one entry in the archive (like we've got here `TTF/, OTF/, etc`) then it'll throw an error.
