From: "Likivik" <Likivik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 04 Aug 2020 11:29:52 +0000
Message-ID: <94073.c668541334@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668541334
X-GitHub-Login: Likivik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the log #94282, it seems there has been a backwards incompatibility after all. I missed that [the newly added `<description>` element](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/2bd559f75d76b514f789e32c5cc9643fd7c1e9a2) can contain a `domain` attribute. Will need to see if this is the same issue.

I think, you are on point, this is what firefox give me when it crashes, since upgrade yesterday:)
```
$ firefox
Fontconfig warning: "/etc/fonts/2.11/fonts.conf", line 5: unknown element "description"
Fontconfig error: "/etc/fonts/2.11/fonts.conf", line 5: invalid attribute 'domain'
Fontconfig warning: "/nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
... many fontconfig warrnigs/errors (unknown element "description") ...
Segmentation fault (core dumped)
```
Full error: https://pastebin.com/72cw68gH
