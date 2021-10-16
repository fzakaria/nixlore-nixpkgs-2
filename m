From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does libreoffice needs a wrapper that launches dbus if needed?
Date: Sat, 16 Oct 2021 18:32:03 +0000
Message-ID: <141600.c944977539@nixpkgs.nixlore.dev>
In-Reply-To: <141600@nixpkgs.nixlore.dev>
References: <141600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141600#issuecomment-944977539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, lack of DBus leads to quite unobvious failure modes, so it's better to start a local instance if there is no global one. And it actually conditionally starts something, not just sets a variable, so I think it could be in its own wrapper for simpler debugging. And Nixpkgs is not only for NixOS with KDE.
> ```
> $ cat $(nix-build -A libreoffice-unwrapped)/bin/soffice
> ```
> Besides dbus, there's `JAVA_HOME` environment variable set there, which we can set in [`default.nix`]([`master`/pkgs/applications/office/libreoffice/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix)) with `makeWrapper`'s `--set-default`.
> Yeah, that could probably be moved to unwrapped.

Fair enough. It would have been nice to prevent double wrapping though, but it's not that important to me personally. Maybe I'll open a PR that will fix that.. Thanks for the reply.
