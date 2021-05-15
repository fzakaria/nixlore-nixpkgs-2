From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.2-pre -> archived, fix build (x86_64-linux)
Date: Sat, 15 May 2021 13:42:44 +0000
Message-ID: <123106.c841661008@nixpkgs.nixlore.dev>
In-Reply-To: <123106@nixpkgs.nixlore.dev>
References: <123106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106#issuecomment-841661008
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, looks like this causes a world-rebuild on darwin. Anything we can do to prevent this, or should I just target `staging` instead?

Maybe it makes sense to move the import into the `#if defined(__linux__)` block instead? But `abort()` is in `<cstdlib>`, that should also hold true for darwin. I guess it's included through another header on darwin, but not on linux.

Edit: Maybe it makes sense to split this into two (or more) packages, one for linux and one for darwin? That way we could fix the linux build (which doesn't have many reverse-dependencies) independent of the darwin build. Would only be a preventive fix for future issues, as it would still cause a darwin rebuild this time, but at least it would be that.
