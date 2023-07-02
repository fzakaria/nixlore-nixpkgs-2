From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Sun, 02 Jul 2023 15:51:17 +0000
Message-ID: <241119.r1509622962@nixpkgs.nixlore.dev>
In-Reply-To: <241119@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#pullrequestreview-1509622962
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The idea is good, but I don't think this is a good approach. Since the wrap is done in the same derivation as the program, if we disable the wrapper we end up needing to recompile the whole babashka.

I would prefer this being a separate derivation, like the mpv or neovim packages, where we have `babashka-unwrapped` to be the non-wrapped derivation and `babashka` is the wrapped one. This way, the wrap can even be modified (e.g. using another JDK) without triggering a recompilation.
