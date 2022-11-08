From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Tue, 08 Nov 2022 00:02:37 +0000
Message-ID: <117224.rc1016015223@nixpkgs.nixlore.dev>
In-Reply-To: <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.patch.3d565d39df75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r1016015223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    # Substitute hard-coded install destinations
> +    substituteInPlace Makefile \
> +      --replace /usr/local/bin $out/bin \
> +      --replace /usr/share/ $out/share/
> +
> +    # Leave stripping to fixup phase
> +    sed -i "/strip/d" Makefile

I think many packages do this on their own. I don't think we should patch it, it doesn't change anything.
