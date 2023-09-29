From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Fri, 29 Sep 2023 20:13:55 +0000
Message-ID: <100205.c1741437640@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-1741437640
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote an overlay to fix this on my machine, but it requires compiling DBus and a bunch of stuff just to embed my modifications in. I am actually tempted to try writing an activation script that does something like:

```bash
mv /etc/dbus-1 /etc/dbus-1.link
rsync -as /etc/dbus-1.link/ /etc/dbus-1/
cat "my mods" >> /etc/dbus-1/session.conf
```

But that's absurd.

Would you accept a PR for fixing this? Seems pretty simple to just modify `pkgs.dbus` to read from a module option and dump that into the 'user specified' section of the file. Ideally also with an option for overriding the _entire_ thing. Much better than having to cause cache misses or deliberately undermine the Nix package manager. :P
