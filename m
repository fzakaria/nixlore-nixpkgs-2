From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcfflasher: init at 4.0.3-beta
Date: Tue, 07 Feb 2023 21:05:47 +0000
Message-ID: <215149.rc1099239988@nixpkgs.nixlore.dev>
In-Reply-To: <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
References: <215149@nixpkgs.nixlore.dev> <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215149#discussion_r1099239988
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcfflasher/default.nix b/pkgs/applications/misc/gcfflasher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildPhase = ''
> +    ./build_posix.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv GCFFlasher $out/bin
> +  '';

```suggestion
```

Ideally this is redundant, once you use cmake to build. Also, please note that when you overwrite a phase, a thing you rarely need to do, you should explicitly runs its pre and post hooks.
