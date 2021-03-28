From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-for-linux: init-at 1.1.5
Date: Sun, 28 Mar 2021 20:55:16 +0000
Message-ID: <117908.rc602931217@nixpkgs.nixlore.dev>
In-Reply-To: <117908.patch.084c3e784431@nixpkgs.nixlore.dev>
References: <117908@nixpkgs.nixlore.dev> <117908.patch.084c3e784431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117908#discussion_r602931217
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "whatsapp-for-linux";
> +  version = "1.1.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/eneshecan/whatsapp-for-linux/archive/v${version}.tar.gz";
> +    sha256 = "6e034d9f7d1dca94df943276ce91227088bc986442ee095d0904f68fb7abbf44";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "eneshecan";
    repo = pname;
    rev = "v${version}";
    sha256 = "...";
  };
```
