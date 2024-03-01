From: "infirit" <infirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-screensaver suspend` doesn't work
Date: Fri, 01 Mar 2024 11:09:22 +0000
Message-ID: <201346.c1972991830@nixpkgs.nixlore.dev>
In-Reply-To: <201346@nixpkgs.nixlore.dev>
References: <201346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201346#issuecomment-1972991830
X-GitHub-Login: infirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty much a bug in xdg-screensaver. See https://bugs.kde.org/show_bug.cgi?id=383575#c4. The core of the issue is that the program calling the dbus interface org.freedesktop.Screensaver has to remain running. xdg-screensaver calls the interface and then exits.

https://people.freedesktop.org/~hadess/idle-inhibition-spec/ch03.html
