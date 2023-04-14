From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Fri, 14 Apr 2023 09:58:41 +0000
Message-ID: <224150.c1508260613@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1508260613
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/vl893j5kphwcnqyf3qrxcmmjc8zrfa5q-icu4c-72.1/lib/libicuuc.so.72: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'

It's a known error. We partially addressed this with https://github.com/NixOS/nixpkgs/pull/223664, but since we didn't properly extend `wrapCCWith` to support our use-case, there still are exceptions: https://github.com/NixOS/nixpkgs/pull/225661

Maybe you could try https://github.com/NixOS/nixpkgs/blob/93b1f3fb0cf6303faf15908e5057373aa118ff47/pkgs/development/libraries/science/math/faiss/default.nix#L39 meanwhile
