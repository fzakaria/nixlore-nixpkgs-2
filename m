From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE, unable to read dark/light color scheme preference
Date: Fri, 10 Feb 2023 08:31:45 +0000
Message-ID: <202810.c1425411810@nixpkgs.nixlore.dev>
In-Reply-To: <202810@nixpkgs.nixlore.dev>
References: <202810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202810#issuecomment-1425411810
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So just to elaborate - there were no crashed/failed services, but I used `busctl` to see what service was responsible for `org.freedesktop.portal.Desktop` which turned out to be `xdg-desktop-portal` (I probably should have been able to guess that).

I then rebooted the machine a few times and every time, the current scheme couldn't be read after start-up but restarting that particular service was enough to make things work.

I'm guessing that whatever component is responsible for providing the portal service with the settings only comes up *after* the portal service is running and that messes it up.
