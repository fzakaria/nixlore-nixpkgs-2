From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 18 Apr 2021 11:45:12 +0000
Message-ID: <119172.rc615386889@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc615362388@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc615362388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r615386889
X-GitHub-Login: dotlambda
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

Okay, but then I think there's no need to additionally list them in `buildInputs`.
