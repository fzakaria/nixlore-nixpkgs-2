From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Wed, 14 Jul 2021 12:34:30 +0000
Message-ID: <129710.rc669573030@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc669205544@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc669205544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r669573030
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -1,14 +1,50 @@
> [...]
> +  "webkit" # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
> +  "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
> +];
> +
> +assert builtins.isBool voiceMessagesSupport;
> +assert builtins.isBool enablePlugins;
> +assert builtins.isBool enablePsiMedia;
> +assert enablePsiMedia -> enablePlugins;

@SuperSandro2000 sorry, don’t do what? Validate input arguments types?
