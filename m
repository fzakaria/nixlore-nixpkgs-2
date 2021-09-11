From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Sat, 11 Sep 2021 13:21:46 +0000
Message-ID: <137003.rc706612598@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r706612598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  unpackCmd = "${dpkg}/bin/dpkg-deb -x $src debcontents";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    substituteInPlace usr/share/${pname}/${pname}.sh \

```suggestion
    substituteInPlace usr/share/jigasi/jigasi.sh \
```
