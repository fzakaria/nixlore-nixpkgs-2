From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server: Fix tests on Darwin
Date: Fri, 13 May 2022 19:00:14 +0000
Message-ID: <172817.rc872699557@nixpkgs.nixlore.dev>
In-Reply-To: <172817.rc872694079@nixpkgs.nixlore.dev>
References: <172817@nixpkgs.nixlore.dev> <172817.rc872694079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172817#discussion_r872699557
X-GitHub-Login: bdd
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

Please be mindful of your communication.
I have 2 or 3 contributions to nixpkgs. I'm rather new. It isn't like I'm insisting to not use idiomatic Nix in my PR, so "please stop [...]" prelude is rather uncalled for.

I tried to glean if this is a common pattern with this repo search:
```
% rg -le 'github\.com/\$\{owner\}'
pkgs/applications/editors/cudatext/update.sh
pkgs/applications/editors/eclipse/plugins.nix
pkgs/applications/video/losslesscut-bin/appimage.nix
pkgs/applications/video/losslesscut-bin/windows.nix
pkgs/applications/video/losslesscut-bin/dmg.nix
pkgs/development/libraries/arguments/default.nix
pkgs/development/libraries/science/biology/bicgl/default.nix
pkgs/development/web/deno/update/librusty_v8.ts
pkgs/development/tools/json2hcl/default.nix
pkgs/development/tools/gomplate/default.nix
pkgs/tools/backup/restic/rest-server.nix
pkgs/tools/networking/dd-agent/datadog-agent.nix
```

I will send another PR, removing interpolation.
