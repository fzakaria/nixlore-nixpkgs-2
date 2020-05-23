From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.4 -> 1.4.5
Date: Sat, 23 May 2020 09:40:53 +0000
Message-ID: <88609.rc429531580@nixpkgs.nixlore.dev>
In-Reply-To: <88609.rc429508022@nixpkgs.nixlore.dev>
References: <88609@nixpkgs.nixlore.dev> <88609.rc429508022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88609#discussion_r429531580
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -6,24 +6,20 @@
> [...]
>  
>    patches = [
> -    # From https://github.com/facebook/zstd/pull/1883
> -    (fetchpatch {
> -      url = "https://github.com/facebook/zstd/commit/106278e7e5fafaea3b7deb4147bdc8071562d2f0.diff";
> -      sha256 = "13z7id1qbc05cv1rmak7c8xrchp7jh1i623bq5pwcihg57wzcyr8";
> -    })
> +    ./fix-legacy-build.patch

Thanks, I've replaced it by a fetchpatch of the merged PR.
