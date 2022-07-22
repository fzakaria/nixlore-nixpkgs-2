From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Fri, 22 Jul 2022 21:55:28 +0000
Message-ID: <182418.rc928009719@nixpkgs.nixlore.dev>
In-Reply-To: <182418.rc927489510@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.rc927489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r928009719
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "alire";
> +  version = "1.3-dev";
> +  src = fetchFromGitHub {
> +    owner = "alire-project";
> +    repo = "alire";
> +    rev = "8f44a810";

I chose this commit because the latest stable version has a broken version of gnatcoll-core that prevents it from building. Since Alire uses a slimmed-down version of gnatcoll-core with the fix already applied, it seemed pointless to manually patch out the relevant problems.
