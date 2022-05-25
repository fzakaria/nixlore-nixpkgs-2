From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 18:54:16 +0000
Message-ID: <174578.rc882013247@nixpkgs.nixlore.dev>
In-Reply-To: <174578.patch.2fb0615a66d2@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.patch.2fb0615a66d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882013247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/update-utils.nix b/pkgs/applications/office/libreoffice/darwin/update-utils.nix
> @@ -0,0 +1,54 @@
> [...]
> +  getLatestStableVersion =
> +    extractLatestVersionFromHtml
> +      (getHtml "https://download.documentfoundation.org/libreoffice/stable/");
> +
> +  # extractSha256FromHtml :: String -> String
> +  extractSha256FromHtml = htmlString:
> +    let
> +      sha256 = (builtins.match ".*([0-9a-fA-F]{64}).*" htmlString);

This could be very easily done with grep and be easy to debug.
