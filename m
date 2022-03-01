From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Tue, 01 Mar 2022 22:57:16 +0000
Message-ID: <162093.rc817210472@nixpkgs.nixlore.dev>
In-Reply-To: <162093.rc816787646@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.rc816787646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r817210472
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,65 +1,72 @@
> [...]
> -# Optional Dependencies
> -, openssl ? null, zlib ? null
> -, enableLibEv ? !stdenv.hostPlatform.isWindows, libev ? null
> -, enableCAres ? !stdenv.hostPlatform.isWindows, c-ares ? null
> -, enableHpack ? false, jansson ? null
> +# Optional dependencies
> +, enableApp ? with stdenv.hostPlatform; !isWindows && !isStatic
> +, c-ares ? null, libev ? null, openssl ? null, zlib ? null

Is there an actual issue here? It's clearer as it is.
We want some inputs to be void and ignored in some cases. Such as building only the lib to bootstrap fetchurl.
