From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loccount: 1.2 -> 2.14
Date: Mon, 02 Jan 2023 19:01:22 +0000
Message-ID: <206410.rc1060164006@nixpkgs.nixlore.dev>
In-Reply-To: <206410.patch.f914350e81dc@nixpkgs.nixlore.dev>
References: <206410@nixpkgs.nixlore.dev> <206410.patch.f914350e81dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206410#discussion_r1060164006
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/loccount/default.nix b/pkgs/development/tools/misc/loccount/default.nix
> @@ -1,18 +1,29 @@
> [...]
> +  excludedPackages = "tests";
> +
> +  nativeBuildInputs = [ python3 ];
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  preBuild = ''
> +    patchShebangs --build ${python3.interpreter} tablegen.py

```suggestion
    patchShebangs --build tablegen.py
```

`patchShenbangs` doesn't take a interpreter argument + this would also not work when cross-compiling because python3 would be for host
