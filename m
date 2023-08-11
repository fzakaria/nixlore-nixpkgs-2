From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Fri, 11 Aug 2023 15:27:30 +0000
Message-ID: <247527.rc1291507938@nixpkgs.nixlore.dev>
In-Reply-To: <247527.patch.9dcecbdb3198@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.patch.9dcecbdb3198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1291507938
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -7,41 +7,34 @@
> [...]
> -      name = "${pname}-${version}";
> -      inherit pname version;
> -    }
> -  else
> -    { inherit name; }
> -) // {
> +fetchurl ({
> +  inherit name;

I'm assuming the `name` is also covered by the `removeAttrs args [ ...]` below, so you can remove that inherit here, as well? Just like `pname` and `version`, which I guess is how they're passed to `fetchurl`, because I don't see that happen explicitly.
