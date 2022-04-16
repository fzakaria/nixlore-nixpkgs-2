From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sat, 16 Apr 2022 20:42:33 +0000
Message-ID: <165781.rc851669149@nixpkgs.nixlore.dev>
In-Reply-To: <165781.rc847182252@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.rc847182252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r851669149
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dynablaster-revenge/default.nix b/pkgs/games/dynablaster-revenge/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    sha256 = "0qpdq8x3sjwgrqrfyfjwsf90rklf3lj0l0x7s8d0ss3yadq110la";
> +  };
> +
> +  postUnpack = ''
> +    export sourceRoot=$sourceRoot/${if isServer then "server" else "client"}
> +  '';
> +
> +  postPatch = lib.optionalString isServer ''

Solved by the nice guy from upstream
