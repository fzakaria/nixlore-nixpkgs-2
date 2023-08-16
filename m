From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: replicate cygwin/msvc parsing hack when unparsing
Date: Wed, 16 Aug 2023 15:19:46 +0000
Message-ID: <235229.r1580878063@nixpkgs.nixlore.dev>
In-Reply-To: <235229@nixpkgs.nixlore.dev>
References: <235229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235229#pullrequestreview-1580878063
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As I wrote in the main PR (I missed this one before, whoops) I don't think we should do this.

`windows-gnu` I already fixed in GNU config, and with https://lists.gnu.org/archive/html/config-patches/2023-08/msg00011.html `window-cygnus` will be accepted too.

I would rather we keep on normalizing things in the way we do, and instead add these cases as tests where we explicitly choose to normalize in a different way (like `x86_64-linux-gnu`).

After a deprecation cycle, and fixing any downstream bugs in GCC etc., we can stop accepting `...-cygwin` and `...-mingw32` if you like, so our deviation from GNU config is reduced.
