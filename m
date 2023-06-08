From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome extensions load error
Date: Thu, 08 Jun 2023 18:57:26 +0000
Message-ID: <236608.c1583171493@nixpkgs.nixlore.dev>
In-Reply-To: <236608@nixpkgs.nixlore.dev>
References: <236608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236608#issuecomment-1583171493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you install it with the Nix package or the extension website?

Executing `nix-env -f . -iA gnomeExtensions.unite` and then restarting GNOME Shell worked flawlessly for me, while the website failed it to even get it installed:

```
Error while installing unite@hardpixel.eu: Failed to execute child process “glib-compile-schemas” (No such file or directory)
```

We probably need to patch GNOME Shell to be able to find glib-compile-schemas, for the reasons mentioned in #235948.
