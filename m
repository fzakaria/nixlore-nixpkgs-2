From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tinyproxy: 1.10.0 -> 1.11.0
Date: Wed, 12 May 2021 21:17:53 +0000
Message-ID: <122757.rc631408414@nixpkgs.nixlore.dev>
In-Reply-To: <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
References: <122757@nixpkgs.nixlore.dev> <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122757#discussion_r631408414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
> @@ -1,55 +1,36 @@
> [...]
> +  configureFlags =
> +    optionals    (withDebug)           [ "--enable-debug" ]             # Enable debugging support code and methods.
> +    ++ optionals (!withXTinyProxy)     [ "--disable-xtinyproxy" ]       # Compile in support for the XTinyproxy header, which is sent to any web server in your domain.
> +    ++ optionals (!withFilter)         [ "--disable-filter"]            # Allows Tinyproxy to filter out certain domains and URLs.
> +    ++ optionals (!withUpstream)       [ "--disable-upstream" ]         # Enable support for proxying connections through another proxy server.
> +    ++ optionals (!withTransparent)    [ "--disable-transparent" ]      # Allow Tinyproxy to be used as a transparent proxy daemon.
> +    ++ optionals (!withReverse)        [ "--disable-reverse" ]          # Enable reverse proxying.
> +    ++ optionals (!withManpageSupport) [ "--disable-manpage_support" ]; # Enable support for building manpages.

Can we just enable all options without the ability to turn them off? That would make the package way less complicated.
