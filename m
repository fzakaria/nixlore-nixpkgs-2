From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 12 Jan 2022 16:45:55 +0000
Message-ID: <152936.rc783257197@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777773786@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777773786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r783257197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,91 +1,28 @@
> [...]
> +let inherit libsForQt5 fetchFromGitHub;
> +in {
> +  nightly = libsForQt5.callPackage ./base.nix rec {
> +    pname = "citra-${branch}";
> +    version = "1737";
> +    branchName = branch;
> +    branchDesc = "A Nintendo 3DS Emulator, this branch contains already reviewed and tested features";
> +    src = fetchFromGitHub {

I'm switching back to fetchSubmodules, thanks for the review!
