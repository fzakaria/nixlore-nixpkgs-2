From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 18:53:17 +0000
Message-ID: <174578.rc882012462@nixpkgs.nixlore.dev>
In-Reply-To: <174578.patch.2fb0615a66d2@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.patch.2fb0615a66d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882012462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/update-utils.nix b/pkgs/applications/office/libreoffice/darwin/update-utils.nix
> @@ -0,0 +1,54 @@
> [...]
> +    extractSha256FromHtml (getHtml (getSha256Url dmgUrl oldVersion newVersion));
> +
> +  # getSha256Url :: String -> String -> String -> String
> +  getSha256Url = dmgUrl: oldVersion: newVersion:
> +    (builtins.replaceStrings [ oldVersion ] [ newVersion ] dmgUrl) + ".sha256";
> +
> +  # nullHash :: String
> +  nullHash = "0000000000000000000000000000000000000000000000000000000000000000";

Use lib.fakeSha256
