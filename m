From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 14:05:55 +0000
Message-ID: <118725.rc608687121@nixpkgs.nixlore.dev>
In-Reply-To: <118725.patch.c1c43413d6ab@nixpkgs.nixlore.dev>
References: <118725@nixpkgs.nixlore.dev> <118725.patch.c1c43413d6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725#discussion_r608687121
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -11,7 +12,17 @@
>  , pyusb
>  , requests
>  }:
> -
> +let
> +  # https://github.com/solokeys/solo-python/issues/110#issuecomment-802945287
> +  fido2_0_8_1 = fido2.overridePythonAttrs(oldAttrs: rec {

This is a red flag to me. Policy is to not override any python packages in the default package set, because that can cause package conflicts if e.g. someone tries to have a python environment with e.g. ``solo-python`` and ``fido2`` in the same environment.

If you're just overriding this for purposes of ``yubikey-manager``, you could try something along the lines of ``conan``: https://github.com/NixOS/nixpkgs/blob/17c66529f686d2138f7a5fdcc66f8cf6c7e052a5/pkgs/development/tools/build-managers/conan/default.nix.

Otherwise, maybe try unpinning the ``fido2`` dependency in ``solo-python``? Since the comment that you linked says that ``solo-python`` isn't being updated soon, maybe we just have to take the hit and mark ``solo-python`` as broken. @jonringer, thoughts?
