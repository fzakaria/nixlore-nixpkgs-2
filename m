From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Tue, 22 Dec 2020 18:06:37 +0000
Message-ID: <107126.rc547423107@nixpkgs.nixlore.dev>
In-Reply-To: <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r547423107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -28,14 +29,16 @@ stdenv.mkDerivation rec {
> [...]
>      "--sharedstatedir=/com"
>    ];
>  
> -  postPatch = ''
> -    # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
> -    substituteInPlace configure.ac --replace 'python''${PYTHON_VERSION}' ${python.executable}
> +  # Small fixes for ndb on darwin
> +  patches = lib.optional stdenv.isDarwin ./darwin.patch;

Since the patch is a noop on other platforms I rather want to enable it on other platforms to avoid bitrot of the patch. Has an attempt made to submit this patch upstream?

```suggestion
  patches = [ ./darwin.patch ];
```
