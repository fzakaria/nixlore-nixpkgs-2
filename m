From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:17:38 +0000
Message-ID: <584100.rc4905239322@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.669332db47f7@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.669332db47f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905239322
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171738.8J2b0CiWMdzXV2Ru39BeM_Mm7kFiqzZAojf8a3eMS-c@z>

> diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
> @@ -42,19 +42,20 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ];
>  
>    pythonImportsCheck = [ "devpi_common" ];
>  
> -  passthru = {
> -    # bulk updater uses wrong tag
> -    skipBulkUpdate = true;
> +  passthru.updateScript = nix-update-script {

As in the rest: keep `skipBulkUpdate`
