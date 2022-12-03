From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Sat, 03 Dec 2022 07:27:56 +0000
Message-ID: <142626.rc1038743787@nixpkgs.nixlore.dev>
In-Reply-To: <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev> <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#discussion_r1038743787
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sc3-plugins/default.nix b/pkgs/development/libraries/sc3-plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    url = "https://github.com/supercollider/sc3-plugins";
> +    rev = "209cf4ffdcc9181b37aedbf4902e4b4d4090d505"; # This is an ordinary git commit hash, the one corresponding to tag "Version-3.11.1".
> +    sha256 = "1cy7g2mvmikml4dg6v4fzw6qr2yv9c94531iwxp501fr9j6z5jh8";
> +      # To determine this sha256 value, I first supplied a garbage one
> +      # and ran `nix-build -L` in the folder containing this file.
> +      # The resulting error suggested this one.
> +    fetchSubmodules = true;
> +  };

is there a reason we are using `fetchgit` not `fetchFromGitHub`? (note the use of pname and version will require you use `stdenv.mkDerivation rev {` on line 8)
```suggestion
  src = fetchFromGitHub {
    owner = "supercollider";
    repo = pname;
    rev = "Version-${version}";
    hash = "sha256-CMryjUzZBVBu5zGMQhJL24uMDf+ObPMaoXXGuqt4x7M=";
    fetchSubmodules = true;
  };
```
