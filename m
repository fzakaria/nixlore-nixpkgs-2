From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 18 Apr 2021 08:22:39 +0000
Message-ID: <119172.rc615362429@nixpkgs.nixlore.dev>
In-Reply-To: <119172.patch.da69e884b8d1@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.patch.da69e884b8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r615362429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +    # the configure script can't auto-locate the following from buildInputs
> +    "--with-lzma=${xz.dev}"
> +    "--with-zlib=${zlib.dev}"
> +    (lib.withFeatureAs withHiredis "hiredis" hiredis)
> +  ];
> +
> +  installFlags = [
> +    "pkgsysconfdir=$(out)/etc/trafficserver"

```suggestion
    "pkgsysconfdir=${placeholder "out"}/etc/trafficserver"
```
