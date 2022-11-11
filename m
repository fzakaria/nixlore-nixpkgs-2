From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.trivial.toHexString should only accept integers.
Date: Fri, 11 Nov 2022 13:27:49 +0000
Message-ID: <200384.c1311696421@nixpkgs.nixlore.dev>
In-Reply-To: <200384@nixpkgs.nixlore.dev>
References: <200384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200384#issuecomment-1311696421
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given an integer, e.g. $255$, its first digit in base $16$ is determined by $\lfloor\frac{255}{16}\rfloor = 15$. In Nix, we do have `255 / 16 == 15`, but given a float, we will have `255.0 / 16 == 15.9375` instead. So, in the case of the issue, $255.0$ is incorrectly converted to `lib.toBaseDigits 16 255.0 == [ 15.9375 0 ]`, causing the error in the hex character conversion.
