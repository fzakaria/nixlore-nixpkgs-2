From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 23:55:09 +0000
Message-ID: <152733.rc777265883@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838548@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777265883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = with pkgs; [
> +    intltool
> +    gobject-introspection
> +  ];
> +
> +  propagatedBuildInputs = with pkgs; [
> +    gobject-introspection

That might have just been caused by `strictDeps`. Setup hooks in general do not like it.
