From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 01:27:41 +0000
Message-ID: <211673.rc1084741870@nixpkgs.nixlore.dev>
In-Reply-To: <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084741870
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "mox-boot-builder";
> +  version = "v2022.08.30";
> +  src = fetchgit {
> +    url = "https://gitlab.nic.cz/turris/mox-boot-builder.git";
> +    rev = "0290b2cd9e14041ef7bcd267840f30d6c0a92ceb";
> +    hash = "sha256-ZlbgJj/KgiDcF7Jl+wdNJi7iSivBIGF0W1qbrcIWBvk=";
> +    fetchSubmodules = false;
> +  };

When given a gitlab source, we should use `fetchFromGitLab`. It uses the archive downloads rather than doing a more costly git clone. You can point it to a non-`gitlab.com` host with the `domain` arg.

Note that this may (will?) change the hash, so make sure to update it as you would usually.
