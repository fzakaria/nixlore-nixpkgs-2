From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 19:46:28 +0000
Message-ID: <174578.rc882051509@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882013247@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882013247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882051509
X-GitHub-Login: tricktron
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

Same reasons as above of trying out a nix only approach.

In my opinion this is also easy to debug because there are tests and the nix-repl is also quite helpful to try out/manually test these functions.
