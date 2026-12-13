From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:18:40 +0000
Message-ID: <584100.rc4905243365@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.df85bb2b3cc4@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.df85bb2b3cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905243365
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171840.ew1g668RxszwVvGuDA2Qe1R8UyIGXVMTLil2Ajjk0s8@z>

> diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
> @@ -71,21 +69,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> -  passthru = {
> -    # bulk updater selects wrong tag
> -    skipBulkUpdate = true;
> -    updateScript = gitUpdater {
> -      # devpi uses a monorepo for server, common, client and web
> -      rev-prefix = "web-";
> -    };
> +  passthru.updateScript = nix-update-script {

Same note about `skipBulkUpdate`
