From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 19:26:11 +0000
Message-ID: <130824.rc673415109@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r673415109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +        let commit = "230f41afeb6939e215e7be6cedd2fb1da6c094a4";
> +        in "https://aur.archlinux.org/cgit/aur.git/plain/sanitize.patch?h=ventoy-bin&id=${commit}";
> +      sha256 = "d250816de0903a5fc5364ee25914a06b1b1595bcfc72dac84ad016e1d30727c4";
> +    })
> +    ./fix-for-read-only-file-system.patch
> +    ./fix-path-to-log.patch
> +  ];
> +  patchPhase = ''

```suggestion
  };

  patches = [
    (fetchpatch {
      name = "sanitize.patch";
      url = "https://aur.archlinux.org/cgit/aur.git/plain/sanitize.patch?h=ventoy-bin&id=230f41afeb6939e215e7be6cedd2fb1da6c094a4";
      sha256 = "d250816de0903a5fc5364ee25914a06b1b1595bcfc72dac84ad016e1d30727c4";
    })
    ./fix-for-read-only-file-system.patch
    ./fix-path-to-log.patch
  ];

  postPatch = ''
```
