From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Wed, 16 Feb 2022 15:59:21 +0000
Message-ID: <160192.rc808160966@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807445093@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807445093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r808160966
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

> You man why dontPatchShebangs? Well it simply throws an error otherwise, dunno how should I phrase it but I will try.

Yeah, that's what I meant. Seems odd that that'd break the program, would love to see the error
