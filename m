From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdevil: init at 1.1.1
Date: Mon, 08 Mar 2021 18:20:00 +0000
Message-ID: <115423.rc589645588@nixpkgs.nixlore.dev>
In-Reply-To: <115423.rc589642863@nixpkgs.nixlore.dev>
References: <115423@nixpkgs.nixlore.dev> <115423.rc589642863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115423#discussion_r589645588
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpdevil/default.nix b/pkgs/applications/audio/mpdevil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    beautifulsoup4 distutils_extra mpd2 notify-py pygobject3 requests
> +  ];
> +
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas "$out/share/glib-2.0/schemas"
> +  '';

likewise why remove the quotes ? It helps appease linters like shellcheck
