From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 12:49:27 +0000
Message-ID: <161221.rc811096971@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r888635175@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r888635175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r811096971
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +openal
> +
> +}:
> +
> +stdenv.mkDerivation{
> +name = "Unigine_Heaven";
> +src = fetchurl {
> +url = "https://assets.unigine.com/d/Unigine_Heaven-4.0.run";

The URL should use the `version` variable if at all possible:
```suggestion
url = "https://assets.unigine.com/d/Unigine_Heaven-${version}.run";
```
