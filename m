From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Mon, 07 Nov 2022 21:32:06 +0000
Message-ID: <196855.rc1015920027@nixpkgs.nixlore.dev>
In-Reply-To: <196855.rc1015454799@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.rc1015454799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1015920027
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "vga-group";
> +    repo = "tauray";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Q3Dv96iptDvmBp9mIVSYzb7EnIzD1kFejwrFuc1HqdU=";
> +    fetchSubmodules = true;

Unfortunately there are no options for that. I'd have to PR such a change upstream first.

IIRC when I asked about it the response I got was that vulkan-headers need to be pinned since tauray uses the C++ bindings which have changed multiple times without warning and glslang is used through its library interface which is unstable. Spirv-headers and OpenXR-SDK are probably okay to replace with a packaged version. `fuchsia_radix_sort` would need to be packaged manually but there are no changes on the horizon to it so it should be quite safe too.
