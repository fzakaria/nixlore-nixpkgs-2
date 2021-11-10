From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Wed, 10 Nov 2021 14:03:30 +0000
Message-ID: <144010.rc746616771@nixpkgs.nixlore.dev>
In-Reply-To: <144010.rc746214285@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.rc746214285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r746616771
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [ pkg-config sphinx wafHook ];
> +  buildInputs = [ libpcap ndn-cxx openssl websocketpp ] ++ lib.optional withSystemd systemd;
> +
> +  wafConfigureFlags = [
> +    "--boost-includes=${boost.dev}/include"
> +    "--boost-libs=${boost.out}/lib"
> +    "--with-tests"
> +  ] ++ lib.optional (!withWebSocket) "--without-websocket";

I just checked for this suggestion and unfortunately the build script won't work with a `--with-websocket` argument: it only allows for the without version and defaults to including it in the build.
A more pleasant version of the solution I hardcoded is with `lib.optionalString`
