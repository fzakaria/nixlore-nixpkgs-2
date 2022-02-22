From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Tue, 22 Feb 2022 23:48:20 +0000
Message-ID: <161221.rc812455195@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r890493938@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r890493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812455195
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +let
> +  version = "4.0";
> +in
> +
> +stdenv.mkDerivation {
> +  name = "Unigine_Heaven";
> +  pname = "Unigine_Heaven";

```suggestion
  pname = "Unigine_Heaven";
  inherit version;
```

The `inherit version;` sets the version field of the "template" derivation used by mkDerivation correctly using the version variable from the let..in section.
