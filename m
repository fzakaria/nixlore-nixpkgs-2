From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitMinimal: build without gettext
Date: Sat, 12 Dec 2026 21:13:59 +0000
Message-ID: <598661.c7659984546@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661#issuecomment-7659984546
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212211359.-wXAHc-OYy6RVYt7gWqWJ3PUuEQY2kL9y5Z_kWvj4SE@z>

> One thing I actually realised just now; despite changes to`withGettext`, `gettext` itself should have also not been included in build-time deps unconditionally. Probably something for the next major git release? Not sure if we want to make another PR to target git right now, since it's a build-time only issue, with `gettext` not persisting beyond that.

Good spot! I'm going to include that change with this PR, as I think it's a reasonable part of this PR and if we need to rebuild everything depending on gitMinimal anyway, we might as well bunch that up.

**Edit**: wait, the build fails without gettext in build inputs, apparently because it can't find `tclsh`.  I'm not sure *why* including `gettext` in `nativeBuildInputs` means `tclsh` is available, but it clearly is...
