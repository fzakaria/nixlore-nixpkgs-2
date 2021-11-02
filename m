From: "jobojeha" <jobojeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utf8cpp's test suite fails on darwin
Date: Tue, 02 Nov 2021 20:10:18 +0000
Message-ID: <144265.c958129636@nixpkgs.nixlore.dev>
In-Reply-To: <144265@nixpkgs.nixlore.dev>
References: <144265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144265#issuecomment-958129636
X-GitHub-Login: jobojeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed an interesting find, which I now see has also occurred in the pull requests pipeline:
https://github.com/NixOS/nixpkgs/pull/140812/checks?check_run_id=4083015895

I can't test this on Darwin unfortunately and my knowledge in that regard is very limited. It would be interesting to see if the package builds correctly anyway (with `doCheck = false;`).

In relation to that, I looked at how homebrew generates the package and they don't run the tests either but check the functionality minimally with this code snippet:
https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/utf8cpp.rb
```
#include <utf8.h>
  int main() {
    unsigned char u[5] = {0, 0, 0, 0, 0};
    utf8::append(0x0448, u);
    return (u[0] == 0xd1 && u[1] == 0x88 && u[2] == 0 && u[3] == 0 && u[4] == 0) ? 0 : 1;
}
```
I know this is not the strongest argument, but you could try if it works for you.

As a fix, I can't think of anything better than omitting the tests with `doCheck = (!stdenv.isDarwin);` right now.
