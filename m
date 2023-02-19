From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: init at 2023.01.17
Date: Sun, 19 Feb 2023 16:42:36 +0000
Message-ID: <216098.rc1111276076@nixpkgs.nixlore.dev>
In-Reply-To: <216098.rc1105208022@nixpkgs.nixlore.dev>
References: <216098@nixpkgs.nixlore.dev> <216098.rc1105208022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216098#discussion_r1111276076
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  buildInputs = [
> +    gnome-themes-extra

@romildo There is not really a way outside of `propagatedUserEnvPkgs`, which is an ugly hack that will not work in some cases. Your best bet is adding a `passthru.parentThemes` or something and creating a NixOS module that deals with it. Some discussion in https://github.com/NixOS/nixpkgs/issues/73967, <https://github.com/NixOS/nixpkgs/issues/39057>…
