From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Thu, 28 Apr 2022 22:38:41 +0000
Message-ID: <166229.c1112717767@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1112717767
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be worthwhile to add both a `dummyCookie` and a `cookieFilePath` argument to the `mixRelease` builder.

defaults:
 - `dummyCookie`: `false`
 - `cookieFilePath`: `null`

asserts:
 - If `dummyCookie` is `true`, then `cookieFilePath` must be `null`.
 - if `dummyCookie` is `false`, then `cookieFilePath` must be a string.
   + `cookieFilePath` MUST be a string or `null`, rather than a nix path (as nix paths are copied into the nix store)

This means that one of the values must be set, and since to my understanding *no* (without fixups) `mixRelease` build will function without a cookie and they will always expect the cookie to be in the nix store, which obviously isn't acceptable, this means that every case is covered cleanly, it just requires input from the derivation author.

The dummy cookie would just be a cookie generated in `/tmp`, generated if it doesn't exist by wrappers on all binaries.
