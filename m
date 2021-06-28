From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add easystroke to available packages
Date: Mon, 28 Jun 2021 15:28:51 +0000
Message-ID: <128513.rc659891253@nixpkgs.nixlore.dev>
In-Reply-To: <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev> <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513#discussion_r659891253
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "easystroke";
> +  version = "patched-2018-12-05";
> +  src = fetchTarball {
> +    url = "https://github.com/thjaeger/easystroke/archive/refs/tags/0.6.0.tar.gz";
> +    sha256 = "0kgzmwxqgbq3cgp2rvj09j9rk6h7ynbibim4mins3wzalgwy68dv";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "thjaeger";
    repo = "easystroke";
    rev = "0.6.0";
    sha256 = "0kgzmwxqgbq3cgp2rvj09j9rk6h7ynbibim4mins3wzalgwy68dv";
  };
```
Per guidelines, the most specific function should be used. Also note that `fetchTarball` is not meant to be used to fetch sources anyway.
