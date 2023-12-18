From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-download-manager: init at 0.1.2
Date: Mon, 18 Dec 2023 20:33:32 +0000
Message-ID: <245900.rc1430618993@nixpkgs.nixlore.dev>
In-Reply-To: <245900.rc1430581610@nixpkgs.nixlore.dev>
References: <245900@nixpkgs.nixlore.dev> <245900.rc1430581610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245900#discussion_r1430618993
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  ] ++ lib.optionals withDocumentation [
> +    doxygen
> +    graphviz
> +  ];
> +
> +  buildInputs = [
> +    boost
> +    cmake-extras

`strictDeps` says it must be in `buildInputs`[1], and I agree with that location. It may only be needed at compile-time, but picking up config modules for `buildPlatform` inputs seems wrong to me.

IIRC `cmake-extras` also has a hardcoded reference to a `qtbase` - I think that would need to be changed if we wanted to put it into `nativeBuildInputs`, otherwise that would refer to the `buildPlatform`'s `qtbase`.

[1]: KDE's `extra-cmake-modules` is usually placed into `nativeBuildInputs`. `strictDeps` says that's wrong, but I don't think any of those derivations have it enabled. This was mentioned in the PR that ~~init'd `cmake-extras` and~~ introduced its first usage.

Edit: It was in [`lomiri.dericeinfo` init](https://github.com/NixOS/nixpkgs/pull/241265#discussion_r1253033868). That might be a simpler derivation to test with if you want to take a look at this.
