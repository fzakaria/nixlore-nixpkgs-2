From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Sun, 09 Aug 2020 16:42:31 +0000
Message-ID: <94329.rc467604189@nixpkgs.nixlore.dev>
In-Reply-To: <94329.patch.872ffacd61ee@nixpkgs.nixlore.dev>
References: <94329@nixpkgs.nixlore.dev> <94329.patch.872ffacd61ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329#discussion_r467604189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/default.nix b/pkgs/misc/emulators/ryujinx/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    dotnet build Ryujinx.sln \
> +      --no-restore \
> +      --configuration Release \
> +      -p:Version=${version}
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

getting wrapped 3 times
```suggestion
  dontWrapGApps = true;
  installPhase = ''
```
