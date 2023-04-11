From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Tue, 11 Apr 2023 00:12:28 +0000
Message-ID: <225503.rc1162182774@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1161989889@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1161989889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1162182774
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -39,6 +50,147 @@ let
> [...]
> +        postFixup = ''
> +          ln -t "$out"/bin -s '${bin.metapost}/bin/'{r-upmpost,updvitomp,upmpost}
> +        '';
> +      };
> +
> +      # xindy is broken on some platforms unfortunately
> +      xindy = if (bin ? xindy)
> +        then orig.xindy

I have updated this one accordingly but I cannot test it here (darwin).
