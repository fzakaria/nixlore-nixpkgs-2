From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Fri, 10 Mar 2023 06:10:58 +0000
Message-ID: <218143.c1463324859@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1463324859
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I pushed the mutter 44.rc commit too fast, it looks like gnome-shell needs to update to 44.rc too and I cannot build gnome-shell 44.rc without patching it like
```bash
substituteInPlace docs/reference/shell/shell-docs.sgml \
  --replace '<xi:include href="xml/shell-embedded-window.xml"/>' ' ' \
  --replace '<xi:include href="xml/shell-gtk-embed.xml"/>' ' '
```
Is there some related issue or MR?

Edit: The corresponding MR is probably https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/2590
Edit 2: I filed https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/6486 (I pasted the build log there)
