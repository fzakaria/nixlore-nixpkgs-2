From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Fri, 09 Jul 2021 00:17:30 +0000
Message-ID: <129503.c876823387@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-876823387
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speedometer is still around 90

Does that mean it also was measuring 90 before building with PGO? If that is the case, then yes something is really wrong. I will try to get around testing these changes to see what is wrong. The only other thing I can think of, that I should have done was build with `++ lib.optional (!buildStdenv.isx86_32 && !buildStdenv.isAarch32 && !buildStdenv.isAarch64) "--enable-rust-simd"` since upstream does that. However, if you are seeing no improvement over firefox without PGO then that is alarming.

Something has changed, Speedometer is not reporting any improvements. I am also seeing `Function control flow change detected (hash mismatch)` in my terminal when I build Firefox with PGO. Something I do not recall seeing before. I will dig into this, thank you for letting me know.
