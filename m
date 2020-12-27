From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sun, 27 Dec 2020 21:50:06 +0000
Message-ID: <107747.c751519992@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-751519992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So according to https://georgegarside.com/blog/macos/vector-magic-crash-el-capitan/, `Accelerate` can be used instead of our `blas`? I once talked with `@danieldk` (not ccing him) about this when I updated suitesparse at https://github.com/NixOS/nixpkgs/pull/98485/files#r493217330 .

Maybe the problem is that we add `Accelerate` on Darwin: https://github.com/NixOS/nixpkgs/blob/c7f75838c360473805afcf5fb2fa65e678efd94b/pkgs/development/interpreters/octave/default.nix#L143 but according to the policy implied in that conversation, we wish to not use `Accelerate`. So, perhaps: you can try and remove it from the build?
