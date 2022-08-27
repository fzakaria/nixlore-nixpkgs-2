From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fire: init at 1.0.0.3
Date: Sat, 27 Aug 2022 17:02:32 +0000
Message-ID: <188515.rc956603160@nixpkgs.nixlore.dev>
In-Reply-To: <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev> <188515.patch.15f87877f129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515#discussion_r956603160
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    repo = "Fire";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-HOXkoX5CjWFdWGP8ngzPgAJ3KKSZ10aKF3CIh4rGRpw=";
> +  };
> +
> +  patches = [
> +    ./0001-Remove-FetchContent-usage.patch

Upstream is currently mixing Git submodules & CMake FetchContent, I've opened an issue asking them to decide on one (preferably submodules so we can just include them with `fetchSubmodules`): https://github.com/jerryuhoo/Fire/issues/46
