From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does libreoffice needs a wrapper that launches dbus if needed?
Date: Thu, 14 Oct 2021 05:52:39 +0000
Message-ID: <141600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141600
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Talking about this:

https://github.com/NixOS/nixpkgs/blob/16608ed2e65d4de4f6804c32ec4cbfbb05af2cd7/pkgs/applications/office/libreoffice/wrapper.sh#L6-L18

Can't we assume that a user running a desktop application like libreoffice would have a working dbus daemon running? Why do we need to add such a wrapper, when there are many environment variables already set in the unwrapped derivations:

```
$ cat $(nix-build -A libreoffice-unwrapped)/bin/soffice
```

Besides dbus, there's `JAVA_HOME` environment variable set there, which we can set in [`default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix) with `makeWrapper`'s `--set-default`.


cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141600
