From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 12:37:32 +0000
Message-ID: <130105.rc669575299@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc668896631@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc668896631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669575299
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libdrm
> +    libuuid
> +    libXdamage
> +    libX11
> +    libXScrnSaver
> +    libXtst
> +    libxcb
> +    libxshmfence

`buildInputs` and `nativeBuildInputs` are unnecessarily confusing. I hope to improve this with my [suggestion here](https://github.com/NixOS/nixpkgs/issues/28327#issuecomment-879815573).

My best explanation is:
 - `buildInputs` is for stuff that is "like" your own build and can become part of the output
 - `nativeBuildInputs` is for stuff that runs during the derivation's build

However, the distinction isn't currently enforced, and I didn't know that `nativeBuildInputs` libraries end up treated like `buildInputs` libraries when `strictDeps = false` (the default).

All of this is mostly relevant for cross compilation, which isn't actually relevant here, but code like this could cause confusion in other readers, which is why I'm asking.

And I didn't ask clearly. I guess what needs to happen is, could you move the libraries to a `buildInputs` attribute?
Programs that run during the build can stay in `nativeBuildInputs`.
