From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvs-studio: init at 7.33.85330.89
Date: Sat, 16 Nov 2024 10:17:33 +0000
Message-ID: <258817.rc1844950864@nixpkgs.nixlore.dev>
In-Reply-To: <258817.rc1842606277@nixpkgs.nixlore.dev>
References: <258817@nixpkgs.nixlore.dev> <258817.rc1842606277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258817#discussion_r1844950864
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvs-studio/package.nix b/pkgs/by-name/pv/pvs-studio/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      system = stdenv.hostPlatform.system;
> +      selectSystem = attrs:
> +        attrs.${system} or (throw "Unsupported system: ${system}");
> +    in
> +    fetchurl {
> +      url = selectSystem {
> +        x86_64-darwin = "https://cdn.pvs-studio.com/pvs-studio-${version}-macos.tgz";
> +        x86_64-linux = "https://cdn.pvs-studio.com/pvs-studio-${version}-x86_64.tgz";

Archiving both via [archive.org](https://web.archive.org) and [archive.is](https://archive.is) didn't work.
