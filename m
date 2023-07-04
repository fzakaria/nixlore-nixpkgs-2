From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Tue, 04 Jul 2023 21:01:24 +0000
Message-ID: <232557.rc1252356906@nixpkgs.nixlore.dev>
In-Reply-To: <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1252356906
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "hikari";
> +  version = "2.0.0.dev120";
> +
> +  src = fetchFromGitHub {
> +    owner = "hikari-py";
> +    repo = "hikari";
> +    rev = version;

To remove the double logic, we can also use the git commit here instead of the variable git_hash.
the update-source-version can also set a rev by the update script.
src.ref can then be used by the substitution in patchPhase.

Possibly adding a comment that we are intentionally using a commit hash here could be useful for later.
