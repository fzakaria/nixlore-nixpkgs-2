From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-du: 0.3.3 -> 0.3.4
Date: Mon, 12 Apr 2021 23:10:06 +0000
Message-ID: <119243.rc612010797@nixpkgs.nixlore.dev>
In-Reply-To: <119243.patch.6abb253811af@nixpkgs.nixlore.dev>
References: <119243@nixpkgs.nixlore.dev> <119243.patch.6abb253811af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119243#discussion_r612010797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -1,30 +1,32 @@
> [...]
>    doCheck = true;
>    checkInputs = [ nix graphviz ];
>  
>    buildInputs = [
>      boost
>      nix
> -  ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
> +  ] ++ lib.optional stdenv.isDarwin Security;

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [ Security ];
```
