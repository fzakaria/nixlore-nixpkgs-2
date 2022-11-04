From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victor-mono: Move LICENSE.txt to fonts directory
Date: Fri, 04 Nov 2022 23:32:35 +0000
Message-ID: <199485.rc1014522875@nixpkgs.nixlore.dev>
In-Reply-To: <199485.rc1014440598@nixpkgs.nixlore.dev>
References: <199485@nixpkgs.nixlore.dev> <199485.rc1014440598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199485#discussion_r1014522875
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -21,6 +21,7 @@ fetchzip {
>  
>      mv $out/OTF $out/share/fonts/opentype
>      mv $out/TTF $out/share/fonts/truetype
> +    mv $out/LICENSE.txt $out/share/fonts/$name-LICENSE.txt

Great, let's remove the `LICENSE.txt` from `$out` then to keep `~/.nix-profile` clean and pristine 🙂 🧼🫧

Thanks for sharing the `nix eval` example, @Artturin. I learned something new about nix and find it quite useful 🙏 so went ahead and created simple zsh helper function named `nix/meta` for convenient nix derivation meta data inspection:
`nix eval nixpkgs#${1:-nix}.meta --json | jaq -r .${2}`
