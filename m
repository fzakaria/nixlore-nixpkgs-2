From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Mon, 20 Jul 2020 15:24:45 +0000
Message-ID: <93480.rc457491249@nixpkgs.nixlore.dev>
In-Reply-To: <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457491249
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, cmake, buildGoModule, fetchgit }:
> +
> +buildGoModule rec {
> +  name = "NoiseTorch-${version}";
> +  version = "0.5.1-beta";
> +  rev = "37b35ce1eed438adee42e50d0cc0ddf48375846e";

Move `rev` into `src`. Also:

```suggestion
  rev = version;
```

Since upstream tags releases.
