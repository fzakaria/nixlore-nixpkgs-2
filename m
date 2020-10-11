From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 11 Oct 2020 13:07:39 +0000
Message-ID: <98316.c706702335@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-706702335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went ahead and:
> 
>     * dropped telepathy from the default session #99531

Yeah, at this point Telepathy is broken for GNOME ecosystem, people gave up on centralised communication platform, only Polari has a semblance of maintained. Only Qt side is still somewhat alive.

Handling it impurely is fine with me to reduce the maintenance effort.

> Another thing I noticed was the not-delightful shell script to find the path to `X` (but they still hardcode to wayland!).
> The fix committed is the most minimal, but I'm wondering if they could have massively simplified [gitlab.gnome.org/GNOME/gdm/-/blob/3.38.0/meson.build#L73](https://gitlab.gnome.org/GNOME/gdm/-/blob/3.38.0/meson.build#L73) by:
> 
>     * Not trying to figure out the perfect directory with crazy directory heuristics
>       And instead just letting the distributor pass the pathes with a meson option at configure. After all the distributor is going to know best if they have some specific setup.
>       Then just `find_program` for `X`, `Xorg`, `Xserver`, and `Xsun` in the case of the option not being used. I wonder if `find_program` will make those paths absolute, since they mentioned
>
> ```
> # When testing for /usr/X11R6, first check with "! -h" for /usr/X11R6
> # and /usr/X11 since they often symlink to each other, and configure
> # should use the more stable location (the real directory) if possible.
> ```
> 
> If upstream really wants the buildsystem to support those environments exactly, then maybe `find_program` `dirs` [0](https://mesonbuild.com/Reference-manual.html#find_program) can be used to extend the lookup.

Agreed. If I maintained GDM, I would just add a Meson option defaulting to `find_program` looking up on `PATH`. I guess we should probe devs on IRC about this.

> And lastly using `fs.parent` [gitlab.gnome.org/GNOME/gdm/-/blob/3.38.0/meson.build#L79](https://gitlab.gnome.org/GNOME/gdm/-/blob/3.38.0/meson.build#L79) to get the `x_path` from `x_bin`.

I am vary of using path manipulation for finding dependencies. After all, we have everything in a different prefix. Looks like `X_PATH` is only used in `data/PreSession.in` and `data/Init.in`. And, I suspect, in `data/Xsession.in` by inheriting the `PATH` from one of the aforementioned.

But this is a mess. There are many different X.org programs used and it is in `/etc` so there might be some expectations of user tweaking too so we probably cannot just use resholved or something.

In conclusion, I would prefer not to touch since I do not understand it and do not really want to dig into X.org stuff any more.
