From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapysdr: cleanup expression; gnuradio: add support for soapysdr plugins in the wrapper
Date: Wed, 13 Sep 2023 19:31:20 +0000
Message-ID: <253847.rc1324975029@nixpkgs.nixlore.dev>
In-Reply-To: <253847.patch.2bdd5de8915f@nixpkgs.nixlore.dev>
References: <253847@nixpkgs.nixlore.dev> <253847.patch.2bdd5de8915f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253847#discussion_r1324975029
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
> @@ -28,6 +28,27 @@
>  , extraPackages ? []
>  # For Adding additional python packaages
>  , extraPythonPackages ? []
> +, soapysdr # For it's passthru.searchPath
> +# soapysdr plugins we add by default. Ideally, we should have a
> +# soapysdrPackages = soapysdr.pkgs attribute set, but until now this wasn't
> +# crucial.
> +, soapyairspy

The duplication here is really not so nice, also if there was a way to have the logic about which wrapper arguments are needed inside of the soapy expression that would be somewhat nicer and allow other dependencies to also not have to rebuild when changing the available plugins. Wouldn't know how that would look like in practice though.
