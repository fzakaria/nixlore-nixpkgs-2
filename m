From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos manual (`man configuration.nix`) duplicates option names into descriptions
Date: Wed, 30 Mar 2022 02:23:23 +0000
Message-ID: <166304.c1082550024@nixpkgs.nixlore.dev>
In-Reply-To: <166304@nixpkgs.nixlore.dev>
References: <166304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166304#issuecomment-1082550024
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 2982bcbcbc87e51a3d59e24004912968e9cf6b7f is where the duplication started occurring.  cc @jtojnar .

So it looks like this broke with upgrade to libxslt 1.1.35.

---

In case it helps anyone looking into this, the bisect script was essentially:
```
#!/bin/sh
nix build -f nixos/release.nix manpages.x86_64-linux
! grep -F 'enable\fR\fR\m[]Whether' -q ./result/share/man/man5/configuration.nix.5
```
(I used a slightly different formulation, but this works :+1:).

---

[libxslt 1.1.35 release notes](https://gitlab.gnome.org/GNOME/libxslt/-/releases/v1.1.35), FWIW.
Not sure if this is our issue, but they do start off mentioning a breaking change: (?)

> Note that conflict resolution for templates was fixed to match the spec. When there are multiple matching templates with the same priority, libxslt now uses the template that occurs last in the stylesheet. This can potentially break stylesheets that rely on the old, badly predictable and non-conformant behavior. The solution is to reorder affected templates.
