From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrlr: init at 6.0.36
Date: Thu, 26 Nov 2020 17:53:35 +0000
Message-ID: <105047.rc531171131@nixpkgs.nixlore.dev>
In-Reply-To: <105047.patch.f91b36c911ce@nixpkgs.nixlore.dev>
References: <105047@nixpkgs.nixlore.dev> <105047.patch.f91b36c911ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105047#discussion_r531171131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    alsaLib curl freetype libX11 libXext libXinerama gtk3 webkitgtk

```suggestion
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [
    alsaLib curl freetype libX11 libXext libXinerama gtk3 webkitgtk
```

Is curl required at runtime? if so it is at wrong place. A wrapper would probably be the right choice here.
