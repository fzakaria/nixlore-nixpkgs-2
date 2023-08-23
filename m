From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Wed, 23 Aug 2023 21:13:12 +0000
Message-ID: <250963.rc1303547614@nixpkgs.nixlore.dev>
In-Reply-To: <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1303547614
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -15,126 +15,192 @@
> [...]
> +    sno = snobol4;
> +    tcl = tk;
> +    texlua = texliveBinaries.luatex;
> +    tlu = texliveBinaries.luatex;
> +  };
> +
> +  # TODO switch to simpler "${name}" (requires a rebuild)
> +  out = runCommand "texlive-${pname}.bin-${version}"

```suggestion
  bin = runCommand "texlive-${pname}.bin-${version}"
```

I think `bin` makes it a bit easier to understand what's going on. (also in the last line)
