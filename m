From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 05 Jan 2022 19:19:22 +0000
Message-ID: <152936.rc779076713@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777773786@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777773786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r779076713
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

You hit the nail on the head here, this recently became a problem with one dependency being newer in canary than nightly. Of course it's possible to create a temporary workaround but that's an extra burden on maintainers.
