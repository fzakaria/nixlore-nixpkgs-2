From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uivonim: init at 20210524
Date: Tue, 25 May 2021 08:52:11 +0000
Message-ID: <124270.rc638589265@nixpkgs.nixlore.dev>
In-Reply-To: <124270.rc638394957@nixpkgs.nixlore.dev>
References: <124270@nixpkgs.nixlore.dev> <124270.rc638394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124270#discussion_r638589265
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
> @@ -0,0 +1,73 @@
> +{ lib, mkYarnPackage, fetchFromGitHub, electron, makeWrapper }:
> +
> +mkYarnPackage rec {
> +  pname = "uivonim";
> +  version = "20210524";

It's unfortunately not that clear-cut.  Using `2021-05-24` without the prefix as version breaks *another* feature of nix-env, namely `nix-env -u` (because it won't subsequently upgrade from 2021-05-24 to 0.29.0).  IMHO we should just default to the `--always` flag here, and then this wouldn't be an issue.

I agree that we should wait for the discussion to conclude, and then change it afterwards.

It's just a bit frustrating that the original "unstable-" convention was added without much thought or discussion, and we now end up staying in the eternal bikeshedding inferno.
