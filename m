From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 19:43:22 +0000
Message-ID: <169296.rc853427015@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853427015
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/cmake.patch b/pkgs/development/libraries/qt-6/cmake.patch
> @@ -0,0 +1,129 @@
> [...]
> +
> +    As of qt 6.3.0, installing components into different prefixes is not
> +    supported. To workaround that, we move files to their designated in the
> +    postInstall hook. However the generated cmake files still have
> +    references to the original prefix, and would cause issues when using
> +    said components as the dependency of other packages. The purpose of this
> +    patch is to closely match the output layout of qt, and rewrite the
> +    generated cmake files to point to the corrected pathes.

Why isn't this possible with `qt.conf`?
