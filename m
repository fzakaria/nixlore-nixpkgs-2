From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 07:22:44 +0000
Message-ID: <125350.rc644549296@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644549296
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +let 
> +  typedbVersion = "2.1.1";
> +  typedbDirLinux = "typedb-all-linux-${typedbVersion}";
> +  typedbDirMac = "typedb-all-mac-${typedbVersion}";
> +  typedbDirWindows = "typedb-all-windows-${typedbVersion}";
> +  typedbDir = if stdenv.hostPlatform.isWindows then typedbDirWindows
> +              else if stdenv.isDarwin          then typedbDirMac
> +                                               else typedbDirLinux;

```suggestion
  typedbDirs.x86_64-linux = "typedb-all-linux-${typedbVersion}";
  typedbDirs.x86_64-darwin = "typedb-all-mac-${typedbVersion}";
  typedbDirs.x86_64-windows = "typedb-all-windows-${typedbVersion}";
  typedbDir = typedbDirs.${system} or throw "unsupported system ${system}";
```

and same for the url
