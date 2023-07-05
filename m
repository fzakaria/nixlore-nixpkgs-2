From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Wed, 05 Jul 2023 12:40:22 +0000
Message-ID: <209203.rc1253049391@nixpkgs.nixlore.dev>
In-Reply-To: <209203.patch.c19472b46e83@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev> <209203.patch.c19472b46e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#discussion_r1253049391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    profile = ''
> +      export LC_ALL=C.UTF-8
> +    '';
> +
> +    multiPkgs = null; # no 32bit needed
> +    extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;
> +    extraInstallCommands = ''
> +      mv $out/bin/{${name},${pname}}

```suggestion
      mv $out/bin/{${pname}-${version},${pname}}
```
