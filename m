From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Thu, 14 Oct 2021 00:18:16 +0000
Message-ID: <141400.c942815852@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-942815852
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Oh, very interesting, I did not know about resholve. I can try modifying the approach here so that it uses resholve instead of meddling with the PATH?
> > 
> > 
> > I wouldn't mind that either, but at that point it'd be very similar if not nearly identical to @abathur's aforementioned aditions, in which case you may as well just add a shellcheck phase to those instead of making an entirely separate function thinking
> 
> There's also the `set -o`'s at the beginning. If @abathur is comfortable with it, I _would_ prefer to just modify his functions to use shellcheck and have the `set`s by default.

While I've been actively putting `resholvePackage` through its paces, I don't have any personal uses of the `resholveScript` and `resholveScriptBin` functions, so I don't have _strong_ opinions about how they should behave and generally prefer deferring to what people with real use-cases think. @kevincox may also have thoughts here?

In the abstract, I'm more-👍 on these the more optional/configurable they are (and the harder it is to make nonsense combinations). For example, resholve most-directly supports valid syntax for OSH/Bash/sh, but the interpreter is configurable (and, indeed, must be configured at present), so things like option portability and maybe ergonomics will matter a bit?
