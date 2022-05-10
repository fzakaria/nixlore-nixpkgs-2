From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Tue, 10 May 2022 08:45:03 +0000
Message-ID: <172230.c1122107067@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1122107067
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If dbus should not be used on OSX, it seems we need to disable it explicitly.
> 
> Ignore what I said before. Dbus is used both for Homebrew and MacPorts.
> 
> I still think this is mostly unnecessary for macOS, but if it builds and works we should keep it.

https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/pulseaudio.rb#L55
https://github.com/macports/macports-ports/blob/master/audio/pulseaudio/Portfile#L49

Sorry, so dbus is disabled in Homebrew and enabled in MacPorts. I think we are not really interested in `dbus` inside Darwin (it does seems to build at least though), so yeah, maybe it makes sense to disable it.
