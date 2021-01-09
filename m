From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Sat, 09 Jan 2021 15:51:32 +0000
Message-ID: <108204.rc554441202@nixpkgs.nixlore.dev>
In-Reply-To: <108204.rc554441135@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev> <108204.rc554441135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#discussion_r554441202
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -78,12 +98,30 @@ in {
> [...]
> +        Put a package into <option>systemPackages</option>,
> +        but wrap its binaries with firejail.
> +        Compared to <option>wrappedBinaries</option>,
> +        this e.g. has the advantage of providing desktop entries and icons.
> +        However, you should be careful about using these packages'
> +        libraries as they will not be wrapped. Note also that applications may
> +        not be firejailed if invoked via a desktop file that specifies an
> +        absolute path to the unwrapped binary.

Oh actually such a check exists. I'd fail the build instead of printing a warning, this way there is no "risk" for the user.
