From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL stopped working in Firefox
Date: Wed, 06 Dec 2023 17:09:54 +0000
Message-ID: <216493.c1843312448@nixpkgs.nixlore.dev>
In-Reply-To: <216493@nixpkgs.nixlore.dev>
References: <216493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216493#issuecomment-1843312448
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case:

```
❯ nix shell 'nixpkgs#libva-utils' -c vainfo
Trying display: wayland
Trying display: x11
libva info: VA-API version 1.20.0
libva error: vaGetDriverNames() failed with unknown libva error
vaInitialize failed with error code -1 (unknown libva error),exit
```

So, presumably, this means that `libva` isn't finding my driver.

As for firefox logs, I'm not sure what I'm looking for, but I can see this at the very top:

```
❯ MOZ_LOG="PlatformDecoderModule:5" firefox
[GFX1-]: glxtest: libEGL no displayERROR
...
```

Other lines seem mostly related to audio.
