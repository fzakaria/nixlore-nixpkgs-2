From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Sat, 18 Mar 2023 12:56:23 +0000
Message-ID: <221692.rc1141014514@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1141000243@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1141000243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1141014514
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    owner = "thenaterhood";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "vAJyCamAI8N2InbMYvtzeuPSLkWT3+xA0yyS2Bp5alw=";
> +  };
> +
> +  strictDeps = false;
> +  doCheck = false;

They are, the build fails without either of them. The tests run when `doCheck` is enabled require a display and therefore fail. Regarding `strictDeps`, see the warning in [this section of the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks); `wrapGAppsHook` doesn't function without it.

I borrowed these from other packages which I can no longer find, as the repository's search functionality no longer seems to return any results for code.
