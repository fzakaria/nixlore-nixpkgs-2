From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gluonts: init at 0.13.5
Date: Sat, 23 Sep 2023 10:49:01 +0000
Message-ID: <255682.rc1334965167@nixpkgs.nixlore.dev>
In-Reply-To: <255682.patch.efe2662713f1@nixpkgs.nixlore.dev>
References: <255682@nixpkgs.nixlore.dev> <255682.patch.efe2662713f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255682#discussion_r1334965167
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpflows/default.nix b/pkgs/development/python-modules/cpflows/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    rev = "96307119fe734c3226b0f685ddaf10f0004fb177"; # gluonts-dependency branch head
> +    hash = "sha256-VtDDjpOv85GbBqv0wyyw4A4XOV+8aoLz8XGM0IB2Fec=";
> +  };
> +
> +  patches = [
> +    ./fix-dependencies.patch
> +  ];
> +

```suggestion
  patches = [
    ./fix-dependencies.patch
  ];
```

Could you please check if it's possible to use `pythonRelaxDepsHook` here? Editing/creating patch files for updates is always a bit of a hassle from my point of view. If the hook doesn't work a `postPatch` section with `substituteInPlace` could also do the job.
