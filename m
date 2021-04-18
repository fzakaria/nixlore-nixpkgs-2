From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 18 Apr 2021 09:55:16 +0000
Message-ID: <119172.rc615373648@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc615362388@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc615362388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r615373648
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +    "--enable-layout=NixOS"
> +    "--enable-experimental-plugins"
> +    (lib.enableFeature enableWCCP "wccp")
> +
> +    # the configure script can't auto-locate the following from buildInputs

It wouldn't work because the upstream build script only searches inside `/usr` and `/usr/local` unless the location is manually specified.

https://github.com/apache/trafficserver/blob/9f9594fd34275263cf3a9f47f643c14144dc8f6c/build/lzma.m4#L51
https://github.com/apache/trafficserver/blob/9f9594fd34275263cf3a9f47f643c14144dc8f6c/build/zlib.m4#L49
