From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Mon, 16 Oct 2023 18:12:19 +0000
Message-ID: <249165.rc1361091243@nixpkgs.nixlore.dev>
In-Reply-To: <249165.patch.eace1c0daea6@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev> <249165.patch.eace1c0daea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#discussion_r1361091243
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -65,13 +74,9 @@ in
> [...]
> -          throw (homeOverlaysFile + " should be a file")
> -        else overlays homeOverlaysFile
> +        overlaysFile homeOverlaysFile
>        else if builtins.pathExists homeOverlaysDir then
> -        if !(isDir homeOverlaysDir) then
> -          throw (homeOverlaysDir + " should be a directory")
> -        else overlays homeOverlaysDir
> +        overlaysDir homeOverlaysDir

This leads to a worse error message, the `isDir` check should be kept because of that.
