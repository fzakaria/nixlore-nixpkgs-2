From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server: Fix tests on Darwin
Date: Fri, 13 May 2022 18:52:17 +0000
Message-ID: <172817.rc872694079@nixpkgs.nixlore.dev>
In-Reply-To: <172817.patch.fdb1595ffb41@nixpkgs.nixlore.dev>
References: <172817@nixpkgs.nixlore.dev> <172817.patch.fdb1595ffb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172817#discussion_r872694079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/rest-server.nix b/pkgs/tools/backup/restic/rest-server.nix
> @@ -1,22 +1,27 @@
> [...]
> -  preCheck = ''
> -    substituteInPlace cmd/rest-server/main_test.go \
> -      --replace "/tmp/restic" "/build/restic"
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      name = "backport_rest-server_tests_os.TempDir.patch";
> +      url = "https://github.com/${owner}/${repo}/commit/a87a50ad114bdaddc895413396438df6ea0affbb.patch";

Please stop interpolating every possible variable. If the org or the repo is renamed GitHub has a redirection and if it is replaced we still have FOD in the hydra cache.
