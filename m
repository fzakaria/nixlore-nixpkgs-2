From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Mon, 06 Feb 2023 11:04:28 +0000
Message-ID: <214869.rc1097236948@nixpkgs.nixlore.dev>
In-Reply-To: <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev> <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#discussion_r1097236948
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    };
> +  };
> +  srcFor = urlpart: fetchurl {
> +    url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${version}/tailwindcss-${urlpart.archStr}";
> +    inherit (urlpart) sha256;
> +  };
> +
> +  src = srcFor archs.${system};

```suggestion
  src = srcFor archs.${system} or (throw "tailwind has not been packaged for ${system} yet.");
```
