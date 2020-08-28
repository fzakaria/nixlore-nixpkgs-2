From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] so: init at 0.4.2
Date: Fri, 28 Aug 2020 16:29:31 +0000
Message-ID: <96540.rc479411761@nixpkgs.nixlore.dev>
In-Reply-To: <96540.patch.3bce24295b45@nixpkgs.nixlore.dev>
References: <96540@nixpkgs.nixlore.dev> <96540.patch.3bce24295b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96540#discussion_r479411761
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/so/default.nix b/pkgs/development/tools/so/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "09zswxxli9f5ayjwmvqhkp1yv2s4f435dcfp4cyia1zddbrh2zck";
> +  };
> +
> +  cargoSha256 = "1ddbhy1plag4ckbmlyj47wnky7vgmfa68msl3hl25h1lwmzaf1aq";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [

Since you have `stdenv` in scope anyway:

```suggestion
  buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin [
```

Then `lib` can be removed from the argument attrset.
