From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Cura 5.0
Date: Sun, 29 May 2022 12:28:59 +0000
Message-ID: <175191.rc884263091@nixpkgs.nixlore.dev>
In-Reply-To: <175191.rc884245808@nixpkgs.nixlore.dev>
References: <175191@nixpkgs.nixlore.dev> <175191.rc884245808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175191#discussion_r884263091
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
> @@ -1,18 +1,38 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Ultimaker";
>      repo = "CuraEngine";
> -    rev = version;
> -    sha256 = "sha256-dx0Q6cuA66lG4nwR7quW5Tvs9sdxjdV4gtpxXirI4nY=";
> +    # TODO: Switch back to `rev = version;` on the next release that has this fix:
> +    #       https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
> +    #       for https://github.com/Ultimaker/CuraEngine/issues/1650

Possibly.

Cura's switch to Conan, especially in `curaengine`, requires various patches because Conan seems to generate CMake targets that are not available without Conan.

Yesterday I managed to hack around that for `curaengine`, but it's more patching of upstream `CMakeLists.txt` files than I like.

That said, I don't know how nixpkgs can use Conan in an offline fashion (and am not familiar with it at all yet).
