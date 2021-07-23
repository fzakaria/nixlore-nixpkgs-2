From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Fri, 23 Jul 2021 16:47:28 +0000
Message-ID: <129950.rc675701139@nixpkgs.nixlore.dev>
In-Reply-To: <129950.r713908433@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev> <129950.r713908433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#discussion_r675701139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/4.2.nix b/pkgs/development/libraries/hamlib/4.2.nix
> @@ -0,0 +1,64 @@
> [...]
> +    Also included in the package is a simple radio control program 'rigctl',
> +    which lets one control a radio transceiver or receiver, either from
> +    command line interface or in a text-oriented interactive interface.
> +    '';
> +    license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
> +    homepage = "http://hamlib.sourceforge.net";
> +    maintainers = with lib.maintainers; [ relrod ];
> +    platforms = with lib.platforms; unix;

```suggestion
  meta = with lib; {
    description = "Runtime library to control radio transceivers and receivers";
    longDescription = ''
    Hamlib provides a standardized programming interface that applications
    can use to send the appropriate commands to a radio.

    Also included in the package is a simple radio control program 'rigctl',
    which lets one control a radio transceiver or receiver, either from
    command line interface or in a text-oriented interactive interface.
    '';
    license = with licenses; [ gpl2Plus lgpl2Plus ];
    homepage = "http://hamlib.sourceforge.net";
    maintainers = with maintainers; [ relrod ];
    platforms = platforms.unix;
```
