From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: init at 1.3.0
Date: Fri, 27 May 2022 22:38:20 +0000
Message-ID: <174712.rc884015589@nixpkgs.nixlore.dev>
In-Reply-To: <174712.rc883830434@nixpkgs.nixlore.dev>
References: <174712@nixpkgs.nixlore.dev> <174712.rc883830434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174712#discussion_r884015589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # Disabling this breaks icon themes (at least)
> +  strictDeps = false;
> +
> +  # Tells the Python builder to use normal building methods instead of using a setup.py
> +  format = "other";
> +
> +  preInstall = ''
> +    patchShebangs --build /build/source/build-aux/meson/postinstall.py

We shouldn't use an absolute path here. Can you figure out a relative path and use that?
