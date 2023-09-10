From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:22:53 +0000
Message-ID: <254359.rc1320731349@nixpkgs.nixlore.dev>
In-Reply-To: <254359@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320731349
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/howdy/default.nix b/pkgs/tools/system/howdy/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    dpkg -x $src $out
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/lib/security/${finalAttrs.pname}/cli.py \

```suggestion
    wrapProgram $out/lib/security/howdy/cli.py \
```

So that overriding `pname` doesn't break `postInstall`.
