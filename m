From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 05:00:40 +0000
Message-ID: <120297.rc618938621@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.73609958b528@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.73609958b528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618938621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unifi-video/default.nix b/pkgs/servers/unifi-video/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  unpackCmd = ''
> +#    runHook preUnpack
> +
> +    dpkg-deb -x $src .
> +    rm -r ./etc
> +
> +#    runHook postUnpack
> +  '';

```suggestion
  unpackCmd = ''
    runHook preUnpack

    dpkg-deb -x $src .
    rm -r etc

    runHook postUnpack
  '';
```
