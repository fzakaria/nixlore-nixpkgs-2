From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Fri, 24 Mar 2023 12:01:32 +0000
Message-ID: <222229.c1482691141@nixpkgs.nixlore.dev>
In-Reply-To: <222229@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#issuecomment-1482691141
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, turns out there is a bit more context in https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/337.

So the commit message could be something like:

```
nixos/fontconfig: Change default antialiasing style to greyscale instead of subpixel

fontconfig before version 2.14.1 was apparently implicitly not using subpixel antialiasing. The fontconfig NixOS module deviated from this, using subpixel antialiasing with `rgb` layout by default.
In fontconfig 2.14.1, subpixel antialiasing was inadvertently enabled as the default: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/2b6afa02ab2b7dd3796a48cf47896c4c6de4d6ba
According to https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/337, that deviates from GNOME/GTK’s defaults, which resulted in apps taking the settings directly from fontconfig (e.g. Firefox) from diverging from GNOME programs.
The change was subsequently reverted in 2.14.2, choosing the greyscale antialiasing explicitly: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/030759b74f5b3ce7fab6d17bbda6377444e82841
Let’s reflect this default setting in the NixOS module.
```

And yeah, the subpixel thing probably deserves release notes mention.
