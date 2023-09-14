From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapysdr: cleanup expression; gnuradio: add support for soapysdr plugins in the wrapper
Date: Thu, 14 Sep 2023 07:40:10 +0000
Message-ID: <253847.rc1325505989@nixpkgs.nixlore.dev>
In-Reply-To: <253847.rc1324975029@nixpkgs.nixlore.dev>
References: <253847@nixpkgs.nixlore.dev> <253847.rc1324975029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253847#discussion_r1325505989
X-GitHub-Login: doronbehar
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

I was thinking (before it was merged without time to disapprove), that maybe `gnuradio.unwrapped` should inherit `soapysdr` in it's `passthru`, and then use that in the wrapper. Then, in case you override `soapysdr`, you will also get the wrapper use the overriden `soapysdr`. However, because we lack `soapysdr.pkgs` attribute set, you will anyway have to override each of these `soapysdr` plugins to use the overriden `soapysdr`...

Currently, if you want to override `soapysdr` for Gnuradio, the safest thing would be to use `overrideScope`.
