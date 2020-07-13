From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 13 Jul 2020 16:39:51 +0000
Message-ID: <89542.c657666126@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-657666126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not expect Nautilus update to fix this, see the [changes](https://ftp.gnome.org/pub/GNOME/sources/nautilus/3.34/nautilus-3.34.3.news) for that release:

> Major changes in 3.34.3:
> * Revert icon emblem fixes in order to prevent performance issues (António Fernandes)
> * Fix crashes often happening when searching (Ondrej Holy)
> * Fix crashes after conflict dialog response (Ondrej Holy)

The reason it works is likely that gvfs module is added to `GIO_EXTRA_MODULES` by the shell but not by the wrapper. We need to add it to the wrapper.
