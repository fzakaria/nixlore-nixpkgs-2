From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdat2img: init at unstable-2021-11-9
Date: Thu, 13 Jan 2022 16:51:34 +0000
Message-ID: <145206.rc784143322@nixpkgs.nixlore.dev>
In-Reply-To: <145206.patch.857d2878552a@nixpkgs.nixlore.dev>
References: <145206@nixpkgs.nixlore.dev> <145206.patch.857d2878552a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145206#discussion_r784143322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sdat2img/default.nix b/pkgs/tools/filesystems/sdat2img/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-NCbf9H0hoJgeDtP6cQY0H280BQqgKXv3ConZ87QixVY=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildCommand = ''
> +    install -D $src/sdat2img.py $out/bin/sdat2img
> +    wrapProgram $out/bin/sdat2img --prefix PATH : ${lib.makeBinPath [ python3 ]}

```suggestion
  buildInputs = [ python3 ];

  buildCommand = ''
    install -D $src/sdat2img.py $out/bin/sdat2img
```

The shebang should now be fixed automatically.
