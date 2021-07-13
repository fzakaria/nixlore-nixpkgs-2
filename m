From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: Add support for manpage references
Date: Tue, 13 Jul 2021 00:36:47 +0000
Message-ID: <130047.c878688940@nixpkgs.nixlore.dev>
In-Reply-To: <130047@nixpkgs.nixlore.dev>
References: <130047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130047#issuecomment-878688940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on Matrix, I prefer having the man page reference decoupled from the (optional) on-line target. Especially for option documentation, which is the next area I will be focusing at.

I feel like adding explicit links is too much effort for option description authors – they would have to look for online versions of the man pages. Especially for the common ones (e.g. [`systemd.time(7)`](https://www.freedesktop.org/software/systemd/man/systemd.time.html)) we could do that automatically, as long as we know about the reference.

The second reason is that I needed some syntax to use by the docbook-to-markdown conversion script. I felt rST roles, or rather MyST syntax are a good choice since we might switch to MyST in the future anyway: https://github.com/NixOS/nixpkgs/pull/105036

The syntax is quite inobtrusive, renders reasonably on regular CommonMark renderers (GitHub) and if person does not know about it, they can always just omit it.

----

Rendered: 

![Documentation for manpage role](https://user-images.githubusercontent.com/705123/125371621-69306e00-e381-11eb-97a5-41de2b6c4d9c.png)
