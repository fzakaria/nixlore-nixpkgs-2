From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow submodules to use custom `lib`/`evalModules`
Date: Mon, 28 Sep 2020 01:10:12 +0000
Message-ID: <98952.c699718509@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952#issuecomment-699718509
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, 1.b and 2.b are actually already a problem, because setting `specialArgs.lib` can cause them.

Here's an idea though:
- Fix 1.b by only allowing *paths* to be passed as submodules that have an `evalModules` set. Because paths can't refer to variables outside. So the problem about using a `lib` from outside can't exist. The only problem with this is that it will be very inconvenient, disallowing many non-problematic cases as well.
- Fix 2.b by not exposing any options for submodules that have an `evalModules` set. This actually sounds kind of reasonable, as the parent module eval won't necessarily be able to process the options returned by the submodule. However the submodule can still expose a rendered documentation as a declared option.
