From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: init at 0.1.0
Date: Tue, 14 Feb 2023 14:48:39 +0000
Message-ID: <216315.rc1105924798@nixpkgs.nixlore.dev>
In-Reply-To: <216315.patch.b4c6ce423b98@nixpkgs.nixlore.dev>
References: <216315@nixpkgs.nixlore.dev> <216315.patch.b4c6ce423b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216315#discussion_r1105924798
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdisplay-info/default.nix b/pkgs/development/libraries/libdisplay-info/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-jfi7RpEtyQicW0WWhrQg28Fta60YWxTbpbmPHmXxDhw=";
> +  };
> +
> +  nativeBuildInputs = [ meson pkg-config ninja edid-decode python3 ];
> +
> +  buildInputs = [ hwdata ];
> +
> +  prePatch = ''

Please respect phases order. As in, patch phase is after unpack and before configure phase.
In this case, please, move `prePatch` to after `src` before `nativeBuildInputs`.
