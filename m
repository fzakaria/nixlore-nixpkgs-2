From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Mon, 17 May 2021 12:57:32 +0000
Message-ID: <123259.rc633506642@nixpkgs.nixlore.dev>
In-Reply-To: <123259.rc633153665@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.rc633153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633506642
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  version = "2021-05-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "organicmaps";
> +    repo = "organicmaps";
> +    rev = version;
> +    sha256 = "sha256-g5AV72JZjgcWKTBkve1dAi9W9ocdeWAROy+HCrsILLE=";
> +    fetchSubmodules = true;

This will be difficult. The project is configured to build those dependencies from source and doesn't detect the system ones. I'd have to patch it upstream, but I'm not very knowledgeable about cmake, so that'd take a while.

Is there a policy for vendored dependencies? There definitely are other packages where we allow it (eg. most of the rust and go based projects).
