From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox start crashes in sway while checking if it's default browser or not.
Date: Mon, 15 Jun 2020 10:48:36 +0000
Message-ID: <90436.c644054048@nixpkgs.nixlore.dev>
In-Reply-To: <90436@nixpkgs.nixlore.dev>
References: <90436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90436#issuecomment-644054048
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Starting Firefox with "Always check if Firefox is your default browser" checked in preferences crashes it possibly only in sway as I haven't tried with other environments.

We'd need some more details on why it crashes. AFAIK the Wayland support in Firefox is still considered experimental, so this might be an upstream bug in Firefox.

E.g. the Sway developers suggest the following ([ISSUE_TEMPLATE.md](https://github.com/swaywm/sway/blob/master/ISSUE_TEMPLATE.md)):
> Additionally, problems with Firefox are almost certainly Firefox bugs, not sway bugs. Start by submitting your issue to the Firefox Bugzilla and come back here only after they confirm otherwise.

> I might need to open a new issue for it, but making firefox default browser setting doesn't do anything in sway.

This might be a NixOS issue. I'm not sure how Firefox implements this, but if they don't use a library it could be due to a missing reference for `xdg-settings`, etc (that could e.g. be confirmed with `strace`).
