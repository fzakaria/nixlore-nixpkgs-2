From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jibri: init at 8.0-93-g51fe7a2
Date: Sat, 21 Aug 2021 00:34:13 +0000
Message-ID: <134237.rc693275857@nixpkgs.nixlore.dev>
In-Reply-To: <134237.patch.5111ac576445@nixpkgs.nixlore.dev>
References: <134237@nixpkgs.nixlore.dev> <134237.patch.5111ac576445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134237#discussion_r693275857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  dontBuild = true;
> +
> +  unpackCmd = "${dpkg}/bin/dpkg-deb -x $src debcontents";

```suggestion
  unpackCmd = "dpkg-deb -x $src debcontents";
```
and add dpkg to nativeBuildInputs.
