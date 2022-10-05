From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Wed, 05 Oct 2022 10:37:06 +0000
Message-ID: <194479.rc987776918@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987437501@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987437501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987776918
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -7,6 +7,8 @@
>  , backend            ? "webengine"
>  , pipewireSupport    ? stdenv.isLinux
>  , pipewire_0_2
> +, enableWideVine     ? false
> +, widevine-cdm

Are you sure it works this way? I tried to implement that but nix somehow always set the variable `widevine-cdm`. In order to *not* install widevine-cdm, I must override qutebrowser and set the `widevine-cdm` variable explicitely to `null` in my nixpkgs overlays (eg. `nixpkgs.overlays =  [ (final: prev: { qutebrowser = prev.qutebrowser.override { widevine-cdm = null; }; }) ];`).

Did I miss something?

[You can see my implementation here](https://github.com/jlamur/nixpkgs/commit/e3429b664a59e06134bb2b1a5c9e7d3bc4d486aa).
