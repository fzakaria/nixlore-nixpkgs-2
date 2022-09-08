From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 11:50:25 +0000
Message-ID: <190129.rc965856711@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965452010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965452010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965856711
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -106,7 +119,50 @@ stdenv.mkDerivation rec {
> [...]
> +                "$p" ||:
> +              patchelf \
> +                --set-rpath "${binary-rpath}" \
> +                "$p" ||:
> +            fi
> +          done
> +          # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +          find -exec touch -t 198001010000.00 {} +

Yeah, this part is messy, and I'm not really happy with it.  The source newpkg files have some weird stuff going on like 000 permissions and duplicate files.

We could possibly keep the timestamps of the unmodified files, but if we're patching some, we probably want those to be deterministic.
