From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 09:50:17 +0000
Message-ID: <165975.c1080438862@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080438862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, testing using the following shows that the patch is not sufficient as is:

```ShellSession
$ env PATH=$(nix-build -A gnome-console)/bin $(nix-build https://github.com/jtojnar/nixpkgs/archive/glib-gnome-console.tar.gz -A glib.bin)/bin/gio launch ~/.local/share/applications/test.desktop
Unknown option --randomarg
```
