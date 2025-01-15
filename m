From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Wed, 15 Jan 2025 15:24:09 +0000
Message-ID: <195231.rc1916850825@nixpkgs.nixlore.dev>
In-Reply-To: <195231.rc1916850285@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.rc1916850285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1916850825
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    sed -i "s/\$${version}/${version}/g" package.json
> +    sed -i "s/\"version\": \".*\"/\"version\": \"${version}\"/" package.json
> +

```suggestion
    ln -s '${vikunja.passthru.frontend}' frontend
```
