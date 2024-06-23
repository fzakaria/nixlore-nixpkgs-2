From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substudy: init at 0.6.10
Date: Sun, 23 Jun 2024 17:41:35 +0000
Message-ID: <256309.rc1650147487@nixpkgs.nixlore.dev>
In-Reply-To: <256309.patch.d681d9126f2f@nixpkgs.nixlore.dev>
References: <256309@nixpkgs.nixlore.dev> <256309.patch.d681d9126f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256309#discussion_r1650147487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  nativeCheckInputs = [ ffmpeg ];
> +
> +  cargoBuildFlags = [ "-p substudy" ];
> +
> +  preCheck = ''
> +    export HOME=(mktemp -=d)

This doesn't do anything?

```suggestion
    export HOME="$(mktemp -d)"
```

or 
```suggestion
```
