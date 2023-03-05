From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openjdk (staging-next, aarch64-linux)
Date: Sun, 05 Mar 2023 09:57:40 +0000
Message-ID: <219513.c1455042713@nixpkgs.nixlore.dev>
In-Reply-To: <219513@nixpkgs.nixlore.dev>
References: <219513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219513#issuecomment-1455042713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected `gnumake` change down to https://git.savannah.gnu.org/cgit/make.git/commit/?id=dc2d963989b96161472b2cd38cef5d1f4851ea34 `[SV 63347] Always add command line variable assignments to MAKEFLAG`. It's an intentional change: https://savannah.gnu.org/bugs/?63347

I'll try to find where `openjdk` relies on missing variables and report the bug there.
