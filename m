From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.31.1 -> 1.32.3
Date: Wed, 12 Apr 2023 16:10:51 +0000
Message-ID: <221462.c1505553386@nixpkgs.nixlore.dev>
In-Reply-To: <221462@nixpkgs.nixlore.dev>
References: <221462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221462#issuecomment-1505553386
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit:
Ahh you're using your local `<nixpkgs>` to do the build which is providing old rust

You can do `nix build github:06kellyjac/nixpkgs/deno#deno` to make sure you get the whole working tree. (You may need to add unstable feature flags)

Or since it looks like you have cloned my branch you can do `nix-build -A deno` to just use the local ./. tree or `nix-build -E 'with import ./. {}; callPackage pkgs/development/web/deno/default.nix {}'` but I would recommend the former

---
This `std::pin::pin` issue should have been resolved by the upgrade to rust 1.68 :upside_down_face:

https://blog.rust-lang.org/2023/03/09/Rust-1.68.0.html#local-pin-construction

![image](https://user-images.githubusercontent.com/9866621/231517966-7ffa23ce-90a7-4706-a350-f7f31f53ba2b.png)

:thinking:
