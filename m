From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Thu, 14 Jan 2021 09:26:08 +0000
Message-ID: <106550.rc557252830@nixpkgs.nixlore.dev>
In-Reply-To: <106550.rc557080347@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev> <106550.rc557080347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#discussion_r557252830
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -42,9 +43,20 @@ mkDerivation rec {
> [...]
> +  escaped_pyqt5_dir = builtins.replaceStrings ["/"] ["\\/"] (toString python3Packages.pyqt5);
> +  platform_tag =
> +    if stdenv.hostPlatform.isDarwin then
> +      "\\\"WS_MACX\\\""
> +    else if stdenv.hostPlatform.isWindows then
> +      "\\\"WS_WIN\\\""
> +    else
> +      "\\\"WS_X11\\\"";

We need the `\"`, I changed it to `''\"WS_X11\"''`.
