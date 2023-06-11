From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:36:53 +0000
Message-ID: <236382.rc1225910048@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.6d7b6f08604a@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.6d7b6f08604a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225910048
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -317,23 +317,29 @@ in (buildEnv {
>    ''
>      rm "$out"/bin/*-sys
>      wrapBin
> -  '' +
> +  ''
> +  + bin.cleanBrokenLinks +

(Incidental: `cleanBrokenLinks` will disappear with the bin container patch. I believe it is already a no-op since we started using `texlinks`.)
