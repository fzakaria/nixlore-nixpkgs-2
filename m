From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Mon, 11 Apr 2022 10:34:45 +0000
Message-ID: <165781.rc847182252@nixpkgs.nixlore.dev>
In-Reply-To: <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r847182252
X-GitHub-Login: SuperSandro2000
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

Does the file exist when not building the server? If so we should always patch to make things easier.
