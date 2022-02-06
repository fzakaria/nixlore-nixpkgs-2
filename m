From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland packages pkgconfig file in both -bin and -dev
Date: Sun, 06 Feb 2022 14:06:07 +0000
Message-ID: <157926.c1030839458@nixpkgs.nixlore.dev>
In-Reply-To: <157926@nixpkgs.nixlore.dev>
References: <157926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157926#issuecomment-1030839458
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunately intentional ATM. See b062135493d524de32106e2c70864c3e2d449e3f. `wayland-scanner` is a binary and not a library but reverse-dependencies do unfortunately tend to find it via the pkgconfig file instead of through `$PATH` (IIRC there was even an extensive discussion regarding this). Anyway, the file shouldn't be in both outputs but it cannot easily be removed from the `dev` output as that should require a lot of Nixpkgs changes to fix the reverse-dependencies.

AFAIK the `priority` attribute can unfortunately not be used per output (which would fix the collision warning which seems to be an error in your case?). Another potential fix might be to use the pkgconfig file from the `bin` output in `dev` as well (IIRC identical files don't generate collision warnings).

> Create a dev environment with wayland

Should be easy to reproduce but a minimal example snippet would always be useful - if only to save some time... :)
