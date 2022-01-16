From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Sun, 16 Jan 2022 22:47:35 +0000
Message-ID: <152936.rc785528702@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r785528702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,91 +1,30 @@
> [...]
> +    branchName = branch;
> +    branchDesc = "A Nintendo 3DS Emulator, this branch contains additional features still under review";
> +    src = fetchFromGitHub {
> +      owner = "citra-emu";
> +      repo = pname;
> +      rev = "${branch}-${version}";
> +      sha256 = "btHcctjeoibg6lbAv8LZ9h/vjJnzeWCgiYosnNUJkUs=";
> +      fetchSubmodules = true;

We should use the system zstd, libressl (the changes done in the fork do not seem code related),
