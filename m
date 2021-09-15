From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trenchbroom, ericw-tools: init
Date: Wed, 15 Sep 2021 20:19:25 +0000
Message-ID: <138042.rc709542846@nixpkgs.nixlore.dev>
In-Reply-To: <138042.patch.24ce53d71db5@nixpkgs.nixlore.dev>
References: <138042@nixpkgs.nixlore.dev> <138042.patch.24ce53d71db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138042#discussion_r709542846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ver = {
> +    year = "2021";
> +    number = "1";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "TrenchBroom";
> +  version = with ver; "${year}.${number}";

You could probably use ``lib.versions.major/minor`` to parse the git tag. Then auto update r-rynatm/nix-update should work.
