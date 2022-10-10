From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Mon, 10 Oct 2022 02:40:20 +0000
Message-ID: <190105.rc990883987@nixpkgs.nixlore.dev>
In-Reply-To: <190105.rc990874139@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.rc990874139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990883987
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,115 @@
> [...]
> +  version = "2022.1.2305383";
>  
>    src = fetchurl {
> -    # actually  https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz but upstream deletes releases
> -    url = "https://web.archive.org/web/20211118024943/https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz";
> -    sha256 = "sha256-SrfI2ZD7KDyttCd8+fo8g4UZKljYYO/SbzqrS9tAcC8=";
> +    # Upstream replaces minor versions, so use archived URL.
> +    url = "https://web.archive.org/web/20220901184735id_/https://ftp.perforce.com/perforce/r22.1/bin.tools/p4source.tgz";

No - Perforce releases updated minor versions by overwriting the old tarball with a new one so we have no way to keep a stable URL to match the hash otherwise.
