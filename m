From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Sat, 19 Feb 2022 00:13:35 +0000
Message-ID: <160192.rc810411067@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807445093@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807445093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r810411067
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postUnpack = ''
> +    sed -i 's/$LIBDIR/$LOCALLIB/g' oil-${version}/src/oil
> +  '';
> +
> +  buildInputs = [ jq peco ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  dontPatchShebangs = true;

Interesting, I haven't seen that before. In that case you should do something like this:
```bash
substituteInPlace src/oil --replace \
  "/usr/bin/env bash" "${runtimeShell}"
```
That way we supply all the dependencies the program needs, instead of relying on `/usr/bin/env bash` being available
