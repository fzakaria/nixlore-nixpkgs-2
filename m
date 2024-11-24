From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvs-studio: init at 7.33.85330.89
Date: Sun, 24 Nov 2024 19:36:34 +0000
Message-ID: <258817.rc1855519860@nixpkgs.nixlore.dev>
In-Reply-To: <258817.rc1842606277@nixpkgs.nixlore.dev>
References: <258817@nixpkgs.nixlore.dev> <258817.rc1842606277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258817#discussion_r1855519860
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

Okay, I just noticed the archives actually appeared on the Wayback Machine after a while.
