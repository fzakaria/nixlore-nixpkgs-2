From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dejavu-fonts-full` is broken (`Can't locate Font/TTF/Font.pm`)
Date: Thu, 29 Jul 2021 21:14:31 +0000
Message-ID: <131956.c889463752@nixpkgs.nixlore.dev>
In-Reply-To: <131956@nixpkgs.nixlore.dev>
References: <131956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131956#issuecomment-889463752
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, figured it out: I frontported `libsFroQt5` and `libreoffice`, because they stopped compiling a while ago (e.g. pinned to latest working commit), but injected a modern perl and stuff into it via an overlay. This broke. So now I'm also injecting `dejavu-fonts`, and it seems to work...
