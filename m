From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Wed, 26 Oct 2022 20:50:29 +0000
Message-ID: <197445.rc1006175012@nixpkgs.nixlore.dev>
In-Reply-To: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1006175012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rpki-client/default.nix b/pkgs/tools/networking/rpki-client/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "8.0";
> +
> +  src = fetchurl {
> +    url = "https://cdn.openbsd.org/pub/OpenBSD/${pname}/${pname}-${version}.tar.gz";
> +    hash = "sha256-W3EMzuLn6UlYflTa+COBFnEXSlDGcXRuWidq+qDOVb4=";
> +  };
> +
> +  propagatedBuildInputs = [

Why are we propagating those? rpki-client looks like a normaly binary so only buildInputs is required and nix does the rest.
