From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 08:44:35 +0000
Message-ID: <257473.c1736966804@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1736966804
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't want to vendor things. We should rather use an appropriate closure tools version from nixpkgs or add an override.

@SuperSandro2000 Makes sense! I'll switch it over to using the `clojure` derivation as before and override its version to the expected one. Should have thought of that!

> Also can we add a short test to know if things break on updates? Than we would be confident that things work even if we don't match the upstream version.

I think the best we can do is detect whether we need to update the tracked version on our end. Testing whether it works with a non-matching version seems intractable as the surface area of clojure tools is quite large and fully exposed via `bb clojure`. Will look into the former!
