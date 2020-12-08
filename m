From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 18:19:34 +0000
Message-ID: <105026.c740816643@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-740816643
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious what came up, since I have used this to build a native nix.

This is nix unstable - although I would think the same would appear in nix 2.3.x. Here is the log:
```
$ nix build --no-write-lock-file github:matthewbauer/nix\?ref=aarch64-darwin --system aarch64-darwin --override-input nixpkgs github:thefloweringash/nixpkgs\?rev=df5d6050aaab7c6e677c4fe68b7732f0b2b5cf13
...
src/libstore/build/derivation-goal.cc:1747:5: warning: unused label 'fallback' [-Wunused-label]
    fallback:
    ^~~~~~~~~
src/libstore/build/derivation-goal.cc:2976:25: error: 'visit<nix::overloaded<(lambda at src/libstore/build/derivation-goal.cc:2980:17), (lambda at src/libstore/build/derivation-goal.cc:2981:17)>, std::__1::variant<AlreadyRegistered, Perh>
            return std::visit(overloaded {
                        ^
/nix/store/ysa3yq9mgv5sfjniaiw7khbcbl6339r4-libc++-10.0.1/include/c++/v1/variant:1587:26: note: 'visit<nix::overloaded<(lambda at src/libstore/build/derivation-goal.cc:2980:17), (lambda at src/libstore/build/derivation-goal.cc:2981:17)>,>
constexpr decltype(auto) visit(_Visitor&& __visitor, _Vs&&... __vs) {
                         ^
src/libstore/build/derivation-goal.cc:3016:58: error: 'visit<nix::overloaded<(lambda at src/libstore/build/derivation-goal.cc:3017:13), (lambda at src/libstore/build/derivation-goal.cc:3021:13)>, std::__1::variant<AlreadyRegistered, Perh>
        std::optional<StorePathSet> referencesOpt = std::visit(overloaded {
                                                         ^
/nix/store/ysa3yq9mgv5sfjniaiw7khbcbl6339r4-libc++-10.0.1/include/c++/v1/variant:1587:26: note: 'visit<nix::overloaded<(lambda at src/libstore/build/derivation-goal.cc:3017:13), (lambda at src/libstore/build/derivation-goal.cc:3021:13)>,>
constexpr decltype(auto) visit(_Visitor&& __visitor, _Vs&&... __vs) {
                         ^
src/libstore/build/derivation-goal.cc:3193:24: warning: binding dereferenced null pointer to reference has undefined behavior [-Wnull-dereference]
                return *(ValidPathInfo*)0;
                       ^~~~~~~~~~~~~~~~~~
src/libstore/build/derivation-goal.cc:3141:38: error: 'visit<nix::overloaded<(lambda at src/libstore/build/derivation-goal.cc:3142:13), (lambda at src/libstore/build/derivation-goal.cc:3161:13), (lambda at src/libstore/build/derivation-g>
        ValidPathInfo newInfo = std::visit(overloaded {
                                     ^
/nix/store/ysa3yq9mgv5sfjniaiw7khbcbl6339r4-libc++-10.0.1/include/c++/v1/variant:1587:26: note: 'visit<nix::overloaded<(lambda at src/libstore/build/derivation-goal.cc:3142:13), (lambda at src/libstore/build/derivation-goal.cc:3161:13), >
constexpr decltype(auto) visit(_Visitor&& __visitor, _Vs&&... __vs) {
                         ^
2 warnings and 3 errors generated.
```
`nix build --no-write-lock-file github:matthewbauer/nix\?ref=aarch64-darwin --system aarch64-darwin --override-input nixpkgs github:thefloweringash/nixpkgs\?rev=5738b751bbf1d454ab9b83e77c3dc55cdc5acd0f` will still fail , but it gets a little bit farther.
