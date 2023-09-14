From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapysdr: cleanup expression; gnuradio: add support for soapysdr plugins in the wrapper
Date: Thu, 14 Sep 2023 07:32:47 +0000
Message-ID: <253847.rc1325496871@nixpkgs.nixlore.dev>
In-Reply-To: <253847.rc1324975029@nixpkgs.nixlore.dev>
References: <253847@nixpkgs.nixlore.dev> <253847.rc1324975029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253847#discussion_r1325496871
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

> The duplication here is really not so nice

You mean, the duplication of the soapy packages as arguments, and also them in the `extraSoapyPackages ? [ ... ]` list?

> also if there was a way to have the logic about which wrapper arguments are needed inside of the soapy expression

Do you mean the wrapper in `soapysdr-with-plugins`?

> allow other dependencies to also not have to rebuild when changing the available plugins

I'm sorry but I'm not sure I understand..
