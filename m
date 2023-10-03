From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.173.4 -> 3.173.20, stop using nixpkgs electron
Date: Tue, 03 Oct 2023 13:27:47 +0000
Message-ID: <247061.rc1344107874@nixpkgs.nixlore.dev>
In-Reply-To: <247061.patch.74710589f146@nixpkgs.nixlore.dev>
References: <247061@nixpkgs.nixlore.dev> <247061.patch.74710589f146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247061#discussion_r1344107874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
> @@ -1,45 +1,38 @@
> [...]
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret stdenv.cc.cc.lib ]}
> +  extraInstallCommands = ''
> +    # directory in /nix/store so readonly
> +    cd $out
> +    chmod -R +w $out
> +    mv $out/bin/${name} $out/bin/${pname}
>  
> +    # fixup and install desktop file

```suggestion
```
that's obvious from the code
