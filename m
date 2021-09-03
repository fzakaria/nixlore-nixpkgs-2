From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libspng: init at 0.7.0-rc3
Date: Fri, 03 Sep 2021 10:14:03 +0000
Message-ID: <136274.rc701774532@nixpkgs.nixlore.dev>
In-Reply-To: <136274.rc701755325@nixpkgs.nixlore.dev>
References: <136274@nixpkgs.nixlore.dev> <136274.rc701755325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136274#discussion_r701774532
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspng/default.nix b/pkgs/development/libraries/libspng/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0n91mr06sr34cqq91738251iaw21h5c4jgjpn0kqfx69ywxcl9fj";
> +  };
> +
> +  buildInputs = [ zlib ];
> +  nativeBuildInputs = [ ninja meson ];
> +

I was checking in libpng, I think you also have to define manually the outputs
```
  outputs = [ "out" "dev" ];
  outputBin = "dev";
```

I think the include stuff is supposed to be part of dev

the build runs in two ways, on the build thing it talks about a cmake way and a meson way. If you remove the meson dependency, does it still build ?

If you run the build with `nix build .#libspng -L -vv` it should give you more verbose output and you should see if the checkphase is running.
