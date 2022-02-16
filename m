From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Wed, 16 Feb 2022 01:58:07 +0000
Message-ID: <158716.c1041013092@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1041013092
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, Houston, we have a problem.

The `plasma-phone-components` package got renamed upstream to `plasma-mobile`, and in 5.24.1's `srcs`. I'm not sure if this package is part of plasma's package distribution, because it wasn't renamed as part of the 5.24.1 release, but instead [plasma-mobile 22.02](https://plasma-mobile.org/2022/02/09/plasma-mobile-gear-22-02/) (which just happened to be released between 5.24.0 and 5.24.1), but it's there in the `desktops/plasma-5/default.nix` as a package. To add to the confusion, there's a package scope named `plasma-mobile` for the apps, which seems to actually contain `plasma-mobile-gear` and should conflict with the new package name.

Do anyone have any idea how we can solve this? Should we just drop the plasma-mobile-fka-plasma-phone-components from desktop? Is it somehow required by the apps scope? The current state of the PR builds here for a pure desktop environment, but of course breaks ofborg and build.

For now, I'm resetting to 5.24.0, and dropping the bug patches, so we can try to get this merged here, and 5.24.1 in a follow-up PR.
