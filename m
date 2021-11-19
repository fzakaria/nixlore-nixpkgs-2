From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry-bemenu: init at 0.9.0
Date: Fri, 19 Nov 2021 16:28:08 +0000
Message-ID: <146613.rc753344292@nixpkgs.nixlore.dev>
In-Reply-To: <146613.patch.1389f383e9d8@nixpkgs.nixlore.dev>
References: <146613@nixpkgs.nixlore.dev> <146613.patch.1389f383e9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146613#discussion_r753344292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry-bemenu/default.nix b/pkgs/tools/security/pinentry-bemenu/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "t-8ch";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-1hlPsPVkqVsx0yO2K1Sbq0A6FgE2Cra3LvfBsuqZjAM=";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config cmake ];

```
When evaluating attribute ‘pinentry-bemenu’:
warning: meson-cmake
Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near /home/hotpi/.cache/nixpkgs-review/pr-146613/nixpkgs/pkgs/tools/security/pinentry-bemenu/default.nix:15:3:
   |
15 |   nativeBuildInputs = [ meson ninja pkg-config cmake ];
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md
```
