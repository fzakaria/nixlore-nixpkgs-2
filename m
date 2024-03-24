From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stderred
Date: Sun, 24 Mar 2024 12:41:18 +0000
Message-ID: <123057.c2016797022@nixpkgs.nixlore.dev>
In-Reply-To: <123057@nixpkgs.nixlore.dev>
References: <123057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123057#issuecomment-2016797022
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like specified in the [README](https://github.com/ku1ik/stderred) – set `LD_PRELOAD="/absolute/path/to/stderred/build/libstderred.so` environment variable. You can get the path by running `nix-build -A stderred` in Nixpkgs directory and then appending `/lib/stderred.so` to it.

Only I would recommend against setting the variable globally (e.g. in shell config) since the effects of `LD_PRELOAD` on random programs are hard to anticipate.
