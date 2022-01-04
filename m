From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Tue, 04 Jan 2022 01:02:44 +0000
Message-ID: <152936.rc777773786@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777773786
X-GitHub-Login: abbradar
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

This is one point where split submodules will sure be problematic. Most likely different tags and branches need different versions of their dependencies -- using a single list of them could lead to build failures or crashes.
