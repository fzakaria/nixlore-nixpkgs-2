From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Fri, 19 Mar 2021 22:27:06 +0000
Message-ID: <114031.c803169305@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#issuecomment-803169305
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The spidermonkey change necessary for this PR was merged to master a few hours ago. I'm getting a build failure for spidermonkey 78.6.0:

```
make[3]: Entering directory '/build/firefox-78.6.0/obj/js/src/rust'
js/src/rust/force-cargo-library-build
/nix/store/0hkwhcpjf1p32p85bc555bpykvh220kz-cargo-1.50.0/bin/cargo rustc  --release --manifest-path /build/firefox-78.6.0/js/src/rust/Cargo.toml -vv --lib --target=x86_64-unknown-linux-gnu  --  -Clto
error: failed to parse manifest at `/build/firefox-78.6.0/Cargo.toml`

Caused by:
  dependency (nix) specification is ambiguous. Only one of `branch`, `tag` or `rev` is allowed.
make[3]: *** [/build/firefox-78.6.0/config/makefiles/rust.mk:299: force-cargo-library-build] Error 101
make[3]: Leaving directory '/build/firefox-78.6.0/obj/js/src/rust'
make[2]: *** [/build/firefox-78.6.0/config/recurse.mk:74: js/src/rust/target] Error 2
make[2]: Leaving directory '/build/firefox-78.6.0/obj'
make[1]: *** [/build/firefox-78.6.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-78.6.0/obj'
make: *** [/build/firefox-78.6.0/config/rules.mk:390: default] Error 2
```
