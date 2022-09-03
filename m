From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 08:27:16 +0000
Message-ID: <189543.c1236074804@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236074804
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has they already made this decision? I haven't read through all those mails but most of what I read was not about lucid. So isn't it premature a bit? (as of myself I wouldn't want to invest in a gui library that will never support wayland so I will definitely continue using gtk)

No, upstream haven't changed it yet but I do not think it's premature.
We as a distribution don't have to be in line with upstream defaults and switching toolkits would solve issues our users have today that will get even worse in 29 because of unfixed GTK issues.

Regarding Wayland we will _already_ have to introduce a distinct Pgtk attribute for that when the time comes as the [Pgtk build is not to be used with X11](https://lists.gnu.org/archive/html/emacs-devel/2022-02/msg00596.html) making that entire point moot.
Here's [another resource](https://lists.gnu.org/archive/html/emacs-devel/2022-04/msg00761.html) stating the same points.

The fact is that GTK support for X11 is degrading and upstream no longer cares about X11 [and has even gone so far as to suggest to drop X11 entirely](https://gitlab.gnome.org/GNOME/gtk/-/issues/5004).
