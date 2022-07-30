From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 20:27:55 +0000
Message-ID: <183960.c1200288900@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200288900
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warnings don't really matter, they're just perl complaining because `LC_TIME` is still set to `en_AT.UTF-8` in your current session, and should go away as soon as that's not the case.

More importantly, to see exactly what part of the activation script outputs the error, could you try running `nixos-rebuild switch` with strace?

Though before doing that, it's probably worth seeing if
```
 grep LOCALE_ARCHIVE /run/current-system/bin/switch-to-configuration
    $ENV{LOCALE_ARCHIVE} = "/nix/store/bykbi1ihjpn0v01lqrlsdpbcsxnpc657-glibc-locales-2.34-210/lib/locale/locale-archive";
```

Points to something that exists.
