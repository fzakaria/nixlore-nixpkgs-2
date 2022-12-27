From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp configuration cannot easily get access to xsession start scripts
Date: Tue, 27 Dec 2022 06:14:58 +0000
Message-ID: <126265.c1365641269@nixpkgs.nixlore.dev>
In-Reply-To: <126265@nixpkgs.nixlore.dev>
References: <126265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126265#issuecomment-1365641269
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is still an issue with xrdp+GNOME on 22.11, including with the normal xrdp configuration (which now seems to to work fine so maybe there's no more need for Enhanced Session). The workaround @ryantm suggested seems not to work anymore, though I could easily be doing it wrong.

Putting

```
dbus-daemon --session --address=unix:path=$XDG_RUNTIME_DIR/bus
```

in a user `.Xclients` file does make it usable.
