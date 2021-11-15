From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Mon, 15 Nov 2021 13:23:37 +0000
Message-ID: <131891.c968906802@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-968906802
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all for the comments / feedback.  Having thought about making this a setup hook I've got some questions that I'd appreciate some guidance on:

1. `makeDesktopItem` is a function that returns a derivation which is then built as part of the calling package.  How can I access the attribute set that's passed to `makeDesktopItem` to make use of that information by `makeDarwinApplication`? I can think of two suggestions (both of which I don't really like):
    1. read-in the built `.desktop` file and transform it (in `sh`, ugh) as part of the setup hook but that feels very hacky given that we've got a nice attribute set that details the application launcher info.
    2. when `stdenv.isDarwin`, make the`makeDesktopItem` derrivation produce a DAL instead of a `.desktop` file.  This has some potential issues though:
        - No `.desktop` files would be generated on Darwin.
        - The behaviour is non-explicit, violating @uri-canva `fixDarwinDylibNames` comment above.
        - Since this derivation is built before the application we can't convert the icon since we don't have access to the source.
 2. How would the setup hook find and convert the appropriate icon? AFAICS there isn't a way to pass parameters to setup hooks.    I suppose I could try and find all `.png` files  and convert/copy those into the DAL?
