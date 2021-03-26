From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: add disconnects hotfix
Date: Fri, 26 Mar 2021 13:34:15 +0000
Message-ID: <117680.rc602297267@nixpkgs.nixlore.dev>
In-Reply-To: <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
References: <117680@nixpkgs.nixlore.dev> <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117680#discussion_r602297267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -44,6 +45,12 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
>  
> +  patches = [(fetchpatch {
> +    name = "disconnect-fix.patch";
> +    url = "https://github.com/bluez/bluez/commit/28ddec8d6b829e002fa268c07b71e4c564ba9e16.patch";
> +    sha256 = "sha256-vzMf1i44e4JrpL7cXbn9oDr+3B+Glf7dPW3QDstEnEM=";
> +  })];

```suggestion
  patches = [
    (fetchpatch {
      name = "disconnect-fix.patch";
      url = "https://github.com/bluez/bluez/commit/28ddec8d6b829e002fa268c07b71e4c564ba9e16.patch";
      sha256 = "sha256-vzMf1i44e4JrpL7cXbn9oDr+3B+Glf7dPW3QDstEnEM=";
    })
  ];
```
