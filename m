From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Thu, 04 Apr 2024 19:47:41 +0000
Message-ID: <239384.c2038081929@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2038081929
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode did you hear back from any appropriate maintainers?
I believe [the patch](https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1909437265) you'd developed above was broken by [this commit](https://github.com/NixOS/nixpkgs/commit/72e550dbcc437cef869a0c9bcaf79485b73b9e1e) which changed a call from `callPackage` to `callPackages` for https://github.com/NixOS/nixpkgs/pull/281192:
```
error: anonymous function at /nix/store/kk826ndl1mkjwb5nyy01ig42aynxwiwy-source/pkgs/development/compilers/rust/1_76.nix:12:1 called with unexpected argument 'buildPackages'

       at /nix/store/kk826ndl1mkjwb5nyy01ig42aynxwiwy-source/lib/customisation.nix:98:16:

           97|     let
           98|       result = f origArgs;
             |                ^
           99|
(use '--show-trace' to show detailed location information)
```

I've been flailing around a bit to try to fix your patch, but am in pretty deep over my head with the customization/splice/callPackage* code and so haven't made much progress.
