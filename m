From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Sun, 02 Apr 2023 06:58:57 +0000
Message-ID: <220761.rc1155253710@nixpkgs.nixlore.dev>
In-Reply-To: <220761.rc1155018908@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.rc1155018908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1155253710
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "picosnitch";
> +  version = "0.12.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/elesiuta/picosnitch/releases/download/v${version}/picosnitch.tar.gz";
> +    sha256 = "92bfa7c75d94a07669d54a62f0e4cc190c3989c7990bc286fdab9f7ae347f336";
> +  };

That was just for fetching the service file with the package, I changed it back to fetchPypi since I added a nixos module and it's easier for me to get the sha256 for fetchPypi than fetchFromGitHub.
