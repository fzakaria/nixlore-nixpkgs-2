From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does libreoffice needs a wrapper that launches dbus if needed?
Date: Thu, 14 Oct 2021 07:59:48 +0000
Message-ID: <141600.c943109834@nixpkgs.nixlore.dev>
In-Reply-To: <141600@nixpkgs.nixlore.dev>
References: <141600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141600#issuecomment-943109834
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Can't we assume that a user running a desktop application like libreoffice would have a working dbus daemon running? Why do we need to add such a wrapper, when there are many environment variables already set in the unwrapped derivations:

Well, lack of DBus leads to quite unobvious failure modes, so it's better to start a local instance if there is no global one. And it actually conditionally starts something, not just sets a variable, so I think it could be in its own wrapper for simpler debugging.

And Nixpkgs is not only for NixOS with KDE.

>```
>$ cat $(nix-build -A libreoffice-unwrapped)/bin/soffice
>```
>
>Besides dbus, there's `JAVA_HOME` environment variable set there, which we can set in [`default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix) with `makeWrapper`'s `--set-default`.

Yeah, that could probably be moved to unwrapped.
