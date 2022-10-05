From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Wed, 05 Oct 2022 11:19:38 +0000
Message-ID: <194479.rc987809847@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987437501@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987437501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987809847
X-GitHub-Login: emmanuelrosa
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

You're right, my bad. Since `widevine-cdm` exists as a package, Nixpkgs will automatically provide it to the qutebrowser package. You'd have to update the qutebrowser definition in all-packages.nix to set `widevine-cdm` to null by default. It's probably not worth doing all of that.
