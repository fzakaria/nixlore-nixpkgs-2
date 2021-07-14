From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Wed, 14 Jul 2021 00:58:16 +0000
Message-ID: <129710.rc669205544@nixpkgs.nixlore.dev>
In-Reply-To: <129710.patch.f8c62c3ac183@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.patch.f8c62c3ac183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r669205544
X-GitHub-Login: SuperSandro2000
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

```suggestion
assert enablePsiMedia -> enablePlugins;
```
We don't do that anywhere.
