From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minipro: init at 0.5
Date: Mon, 10 May 2021 23:18:10 +0000
Message-ID: <121766.rc629742126@nixpkgs.nixlore.dev>
In-Reply-To: <121766.patch.ffaa5312395e@nixpkgs.nixlore.dev>
References: <121766@nixpkgs.nixlore.dev> <121766.patch.ffaa5312395e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121766#discussion_r629742126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/minipro/default.nix b/pkgs/tools/misc/minipro/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "minipro";
> +    rev = version;
> +    sha256 = "sha256-Hyj2LyY7W8opjigH+QLHHbDyelC0LMgGgdN+u3nNoJc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config which ];
> +  buildInputs = [ libusb1 ];
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" "CC=cc" ];

```suggestion
  makeFlags = [
    "DESTDIR=$(out)"
    "PREFIX="
    "CC=${stdenv.cc.targetPrefix}cc"
  ];
```
