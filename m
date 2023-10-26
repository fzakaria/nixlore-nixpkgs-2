From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 26 Oct 2023 09:59:10 +0000
Message-ID: <260580.rc1372907159@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1372907159
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,167 @@
> [...]
> +          ];
> +        runScript = "/bin/Viber";
> +        extraInstallCommands = ''
> +          mv $out/bin/${pname}-${version} $out/bin/Viber
> +          ln -s ${package.unwrapped}/share $out/share
> +        '';
> +        passthru = {
> +          unwrapped = pkgs.callPackage unwrappedPackage { };

```suggestion
          unwrapped = pkgs.callPackage ./unwrapped.nix { };
```
