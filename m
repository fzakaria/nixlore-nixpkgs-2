From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Thu, 12 Nov 2020 16:22:57 +0000
Message-ID: <101813.c726183422@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-726183422
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed it down even more, there is this very funny font `Adobe Blank` which `maps 1,111,998 Unicode code points to 2,048 non-spacing and non-marking glyphs`. After I filter it from `google-fonts` derivation, everything becomes snappy again. (`(setf face-ignored-fonts '("Adobe Blank"))` also works). Maybe it'd be a good idea to filter it out from `google-fonts`, at least by default - from https://blog.typekit.com/2013/03/28/introducing-adobe-blank/ is seems that web is primary use case, and I see little reason to have this font installed system-wide.

I've discovered this by running emacs with `FC_DEBUG=1` env variable, the insanely long list of covered characters starts to be immediately noticeable - even printing debug information takes a lot of time.

And BTW, performance improvements from using `fontconfig` from master are noticeable, but only for synthetic cases like `describe-font`. `view-hello-file` and files I'm working on (xml with translations to a lot of different languages) works perfectly fine even with stock nixpkgs version.
