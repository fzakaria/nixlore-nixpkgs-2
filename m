From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Sun, 03 Apr 2022 16:35:42 +0000
Message-ID: <163374.c1086903595@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086903595
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I was quite wrong, but also after spending a few hours being confused it makes sense now.

(click to open some ramblings)
So I decided to check the most direct way I can thing of:
```console
$ nix build $(nix show-derivation $(which nix-env) | jq -r 'values[].env.src')
$ grep -n -C2 -R '<REPEAT>' result/
result/src/libexpr/eval.cc-127-    case tAttrs: {
result/src/libexpr/eval.cc-128-        if (!v.attrs->empty() && !seen.insert(v.attrs).second)
result/src/libexpr/eval.cc:129:            str << "<REPEAT>";
result/src/libexpr/eval.cc-130-        else {
result/src/libexpr/eval.cc-131-            str << "{ ";
--
result/src/libexpr/eval.cc-143-    case tListN:
result/src/libexpr/eval.cc-144-        if (v.listSize() && !seen.insert(v.listElems()).second)
result/src/libexpr/eval.cc:145:            str << "<REPEAT>";
result/src/libexpr/eval.cc-146-        else {
result/src/libexpr/eval.cc-147-            str << "[ ";
```
~~But the `nix-env` in question doesn't *seem* to generate `<REPEAT>`s into `manifest.nix`... anymore?~~
~~I'm not sure I understand what happened.~~

After every system upgrade, I run `nix-env -u --always` (or at least used to, before switching to `home-manager` the other day), and that succeeded. Presumably *that* left me with the broken `manifest.nix` with `<REPEAT>`s in it.

But why is everything I did since `NIX_PATH="REPEAT=/dev/null" nix-env --upgrade` not causing the bug again?

Best guess right now is the `nix::Value`s aren't deduplicated in memory, so you can only trigger this with multiple installs/upgrades?

In short, I didn't notice the original repro had *two* installed packages and apparently the only multi-package operation I ever did was the bulk upgrade (after the system-level `nixos-rebuild switch --upgrade`).

After the move to `home-manager` it's a bit annoying to mess with `nix-env` but I was able to use `NIX_PROFILE` to demonstrate the problem still being in my `nix-env`:
```console
$ cd $(mktemp -d)
$ ln -s . profile
$ NIX_PROFILE=$PWD/profile nix-env -iA nixos.gnumake nixos.gnupg
installing 'gnumake-4.3'
installing 'gnupg-2.3.4'
$ grep '<REPEAT>' ./profile/manifest.nix # most of the output replaced with "..." for brevity
... license = <REPEAT>; ...
... maintainers = [ ... <REPEAT> ]; ...
... platforms = <REPEAT>; ...
$ NIX_PROFILE=$PWD/profile nix-env -iA nixos.hello
installing 'hello-2.12'
error: file 'REPEAT' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at /nix/store/a8fqrf8j3sv7fngmx0zzix22508fggrd-env-manifest.nix:1:2758:
```
