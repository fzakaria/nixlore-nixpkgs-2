From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Fri, 27 May 2022 17:03:48 +0000
Message-ID: <174783.c1139805221@nixpkgs.nixlore.dev>
In-Reply-To: <174783@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#issuecomment-1139805221
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vehemently oppose that idea ("filter [...] out of the rebuild count").

1. I do not want to set a precedent of special-casing attributes in ofborg.
2. If they should not individually count as part of the rebuild count, then they should not be discoverable in a way that ofborg will try to count them.

Graham and I briefly discussed one possible way to address this: a `home-assistant-component-tests` derivation, with each individual test available in the `passthru` of that derivation. This way ofborg will think of `home-assistant-component-tests` as a single derivation, but the individual component tests may still be built by utilizing the `passthru` functionality.
