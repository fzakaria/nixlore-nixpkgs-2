From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klingon-piqad-hasta: Init at 203
Date: Sat, 03 Dec 2022 07:19:06 +0000
Message-ID: <151390.rc1038742921@nixpkgs.nixlore.dev>
In-Reply-To: <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
References: <151390@nixpkgs.nixlore.dev> <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151390#discussion_r1038742921
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/klingon-piqad-hasta/default.nix b/pkgs/data/fonts/klingon-piqad-hasta/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    maintainers = [ maintainers.chkno ];
> +  };
> +}).overrideAttrs (_: {
> +  postFetch = ''
> +    mkdir -p $out/share/fonts
> +    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +  '';
> +})

you should be able to pass `postFetch` to `fetchzip` in via attrs:
```nix
fetchzip {
  postFetch = "...";
}
```
