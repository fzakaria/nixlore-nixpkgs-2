From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 10:48:50 +0000
Message-ID: <189543.c1236094341@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236094341
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the choices "looks worse but much better stability" and "looks better but crashes" I think the choice should clearly be the former.

Well, I never had Emacs-GTK crash with me, at least not because GTK itself (most of my crashes that I had with Emacs I remember that I could reproduce in other toolkits too). But I will take your word here.

> The daemon mode is a core feature of Emacs, GTK is not (and I'd like to point out that I don't use this myself so I'm not arguing in my own self interest here).

I could also argue that GTK is a core feature. Most users expect for all of their applications to respect their theme settings (I am talking about the Desktop here, not theming inside Emacs), and the GTK port does (for the vast majority of users at least, since most people have a GTK theme setup) while the Lucid port doesn't.

> I on the other hand do not expect to switch defaults to the pgtk build any time soon, certainly not within the next couple of years and given how reluctant the GTK upstream is to fix X11 related bugs.

This is what I meant actually (this is why I said that we will not do this on Emacs 29). I think this will be probably on Emacs 30 or 31 (so from 2 to 4 years), hopefully.

===

To make it clear, I am not completely against this change, but I still think this is premature. I would prefer that we either:
- Follow what other distros are doing
- Follow upstream

And why? Because I think familiarity matters too, and if you're switching from other distro and them you found out that the `emacs` from distro X is different from `emacs` in nixpkgs, this is one more thing to get confused when you're starting. And I think both other distros and upstream still use the GTK port as the default one.
