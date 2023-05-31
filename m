From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: build with buildMozillaMach
Date: Wed, 31 May 2023 13:40:59 +0000
Message-ID: <233305.rc1211739013@nixpkgs.nixlore.dev>
In-Reply-To: <233305.patch.46498d8032f4@nixpkgs.nixlore.dev>
References: <233305@nixpkgs.nixlore.dev> <233305.patch.46498d8032f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233305#discussion_r1211739013
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -1,233 +1,56 @@
> [...]
> +  pname = "mullvad-browser";
> +  applicationName = "Mullvad Browser";
> +  binaryName = "mullvadbrowser";
> +  branding = "browser/branding/mb-release";
> +  # mullvad-browser is based on firefox ESR but since we can't properly keep track of the exact ESR version it uses,
> +  # we will just inherit it here from the version in nixpkgs. The reason we need to use a firefox version is because
> +  # some patches are applied conditionally with lib.versionAtLeast.
> +  version = "${firefox-esr.version}-dummy"; # TODO: find a better solution as this will trigger rebuilds if changed.

I think we just have to set the actual ESR version here manually, even if it's annoying to update.
