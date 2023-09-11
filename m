From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.prometheus.exporters.nextcloud, with 0.5.1 not able to use nextcloud auth token
Date: Mon, 11 Sep 2023 14:04:26 +0000
Message-ID: <176849.c1713957715@nixpkgs.nixlore.dev>
In-Reply-To: <176849@nixpkgs.nixlore.dev>
References: <176849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176849#issuecomment-1713957715
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @raboof I don't use `tokenFile` in my config, so it's simply left at default (`""`). It seems with this update, I'm now getting this error:
> 
> ```
>        error: A definition for option `services.prometheus.exporters.nextcloud.tokenFile' is not of type `path'. Defin
> ition values:                                                                                                         
>        - In `/nix/store/ifdk68fj3gv9fyfvkyh2ay88qybh2dd9-source/modules/nixos/services/nextcloud.nix': ""
> ```
> 
> It seems like both `passwordFile` and `tokenFile` should be `types.nullOr types.path` and check for `null`, rather than the non-path `""`? Otherwise, I think this breaks those of us who just use a `passwordFile`.

Ouch, sorry about that - I'm sure I looked at the derivation output when only `passwordFile` was set, but apparently I broke it again in a subsequent refactor.

Would https://github.com/NixOS/nixpkgs/pull/254563 fix it for you?
