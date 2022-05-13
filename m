From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server: Fix tests on Darwin
Date: Fri, 13 May 2022 15:36:20 +0000
Message-ID: <172817.rc872529238@nixpkgs.nixlore.dev>
In-Reply-To: <172817.rc872523069@nixpkgs.nixlore.dev>
References: <172817@nixpkgs.nixlore.dev> <172817.rc872523069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172817#discussion_r872529238
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/rest-server.nix b/pkgs/tools/backup/restic/rest-server.nix
> @@ -13,10 +13,7 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-8x5qYvIX/C5BaewrTNVbIIadL+7XegbRUZiEDWmJM+c=";
>  
> -  preCheck = ''
> -    substituteInPlace cmd/rest-server/main_test.go \
> -      --replace "/tmp/restic" "/build/restic"
> -  '';
> +  patches = [ ./0002-Backport-rest-server-tests-os-TempDir.patch ];

from master branch of project's repo. they didn't cut a release newer than what we work with here, 0.11.0.
