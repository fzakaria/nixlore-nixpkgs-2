From: "BentonEdmondson" <BentonEdmondson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapProgram: move the wrapped binary to `$out/libexec` instead of leaving it in place (usually `$out/bin`)
Date: Sat, 23 Oct 2021 16:28:59 +0000
Message-ID: <142674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142674
X-GitHub-Login: BentonEdmondson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now if you run `wrapProgram` on a binary in `$out/bin`, it will wrap the script and move the script to `$out/bin/.script-wrapped`. Because the wrapped script shouldn't be facing the people calling it, it would make more sense to put it in ~~`$out/libexec/.script-wrapped`~~ [`$out/libexec/script`](https://github.com/NixOS/nixpkgs/issues/142674#issuecomment-950230418).

I think this would allow this to be removed: https://github.com/NixOS/nixpkgs/blob/663a0f328ff5388c98ebe58715b72cf4b0f546ac/nixos/modules/config/system-path.nix#L167-L168

I don't know the cleanest way to make `wrapProgram` aware of the location of `$out/libexec` though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142674
