From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Sat, 16 Sep 2023 10:36:27 +0000
Message-ID: <244197.c1722200178@nixpkgs.nixlore.dev>
In-Reply-To: <244197@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#issuecomment-1722200178
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, it was for `passthru.tests`. The actual problem:
>
> ```
> # golang.design/x/clipboard
> vendor/golang.design/x/clipboard/clipboard_darwin.go:16:9: fatal error: 'Cocoa/Cocoa.h' file not found
> #import <Cocoa/Cocoa.h>
>         ^~~~~~~~~~~~~~~
> 1 error generated.
> error: builder for '/nix/store/8qpa4gphzlvhbi1s6zcavml034zw4r1a-netclient-0.20.6.drv' failed with exit code 1;
>        last 10 log lines:
>        > Building subPackage ./config
>        > Building subPackage ./daemon
>        > Building subPackage ./firewall
>        > Building subPackage ./functions
>        > Building subPackage ./gui
>        > # golang.design/x/clipboard
>        > vendor/golang.design/x/clipboard/clipboard_darwin.go:16:9: fatal error: 'Cocoa/Cocoa.h' file not found
>        > #import <Cocoa/Cocoa.h>
>        >         ^~~~~~~~~~~~~~~
>        > 1 error generated.
>        For full logs, run 'nix log /nix/store/8qpa4gphzlvhbi1s6zcavml034zw4r1a-netclient-0.20.6.drv'.
> ```
@Lord-Valen  Can you please take a look if the buildInputs looks good. It makes sense to me to have it like this, but it might not be the correct way
