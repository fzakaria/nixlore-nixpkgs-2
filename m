From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 04 Oct 2020 07:38:30 +0000
Message-ID: <98316.c703216363@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-703216363
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased because I felt like we were nearing the point of having too many commits.
These are my changes that needed review https://github.com/NixOS/nixpkgs/compare/067716156e9bd760bcd4db4d132f4cd8a8d3da02...81a6702734cc11ccba3f81fd6adb1020311a18b9

I went ahead and:
- dropped telepathy from the default session https://github.com/NixOS/nixpkgs/issues/99531
- fixed'up gdm some more

And we still need to write a GDM meson patch.

Another thing I noticed was the not-delightful shell script to find the path to `X` (but they still hardcode to wayland!).
The fix committed is the most minimal, but I'm wondering if they could have massively simplified https://gitlab.gnome.org/GNOME/gdm/-/blob/3.38.0/meson.build#L73 by:
* Not trying to figure out the perfect directory with crazy directory heuristics
And instead just letting the distributor pass the pathes with a meson option at configure. After all the distributor is going to know best if they have some specific setup.  
Then just `find_program` for `X`, `Xorg`, `Xserver`, and `Xsun` in the case of the option not being used. I wonder if `find_program` will make those paths absolute, since they mentioned

```
# When testing for /usr/X11R6, first check with "! -h" for /usr/X11R6
# and /usr/X11 since they often symlink to each other, and configure
# should use the more stable location (the real directory) if possible.
```

If upstream really wants the buildsystem to support those environments exactly, then maybe `find_program` `dirs` [0](https://mesonbuild.com/Reference-manual.html#find_program) can be used to extend the lookup.

And lastly using `fs.parent` https://gitlab.gnome.org/GNOME/gdm/-/blob/3.38.0/meson.build#L79 to get the `x_path` from `x_bin`.
