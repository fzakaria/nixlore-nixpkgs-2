From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3,opencv4: disable some unnecessary vendoring on Darwin
Date: Thu, 21 Sep 2023 14:43:09 +0000
Message-ID: <256444.c1729729284@nixpkgs.nixlore.dev>
In-Reply-To: <256444@nixpkgs.nixlore.dev>
References: <256444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256444#issuecomment-1729729284
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @gbtb who touched the tests last AFAICT and might be able to help too :)

Hi. When I've added test support for opencv4 in nixpkgs, I've also noticed that x86-64_darwin tests [had not been working properly](https://github.com/NixOS/nixpkgs/pull/208351#issuecomment-1368386700) and chose to ignore them [for that platform](https://github.com/NixOS/nixpkgs/blob/652f79f16469f6006877cb3dd7a1e6148cdaf9a9/pkgs/development/libraries/opencv/4.x.nix#L494)
Considering flakiness of the tests for x86_64-linux platform, I also had to ignore some categories of tests that failed for various reasons. But then it was stable both locally and on CI. I haven't looked how the tests behave on Hydra since then. Maybe we can ignore offending tests or the whole test suite by removing it from test list [here](https://github.com/gbtb/nixpkgs/blob/66efeba6775c493bf264e8652481042d22ad35d1/pkgs/development/libraries/opencv/tests.nix)
P.S. FYI, both maintainers listed here haven't been active in a while, and they never responded to me when I worked on my PR :)
