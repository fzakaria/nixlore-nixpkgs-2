From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox module: unable to pass third-party native messaging hosts
Date: Fri, 21 Apr 2023 16:59:15 +0000
Message-ID: <227303.c1518102520@nixpkgs.nixlore.dev>
In-Reply-To: <227303@nixpkgs.nixlore.dev>
References: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303#issuecomment-1518102520
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it is possible to build your own firefox derivation, and passing `extraNativeMessagingHosts = [ pkgs.web-eid-app ]` in there - but agreed, the config bit is a bit redundant.

I'd like the following:

`programs.firefox.nativeMessagingHosts` should accept a list of packages containing json files pointing to native extensions:

```
programs.firefox.nativeMessagingHosts = with pkgs;[
  gnomeExtensions.gsconnect
  ff2mpv
];
```

`nixpkgs.config.firefox` bits are removed.

The current `programs.firefox.nativeMessagingHosts.{browserpass,bukubrow,tridactylNative,…}` options can be removed - it's quite trivial to just add the packages to `programs.firefox.nativeMessagingHosts` directly.

For symmetry, we might also want to rename `extraNativeMessagingHosts` in `pkgs/applications/networking/browsers/firefox/wrapper.nix` to only `nativeMessagingHosts`, because there's no module system magic setting it from other places.
