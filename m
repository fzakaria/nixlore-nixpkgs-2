From: "brumik" <brumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Fri, 26 Apr 2024 10:03:19 +0000
Message-ID: <245519.c2079056108@nixpkgs.nixlore.dev>
In-Reply-To: <245519@nixpkgs.nixlore.dev>
References: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519#issuecomment-2079056108
X-GitHub-Login: brumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone provide me an example how to fix this? I understand that you probably have a grasp of what going on, and I was able to kinda understand it, but somebody fairly new to nix, trying to use langchain in python with poetry, I have no idea what to do here.

I spent a day with it without luck.

```
      in {
        default = let
          poetryEnv = mkPoetryEnv {
            projectDir = self;
            preferWheels = true;
          };
        in poetryEnv.env.overrideAttrs(old: {
          buildInputs = with pkgs.${system}; [
            cudaPackages_12.libnvjitlink.lib
            # https://github.com/NixOS/nixpkgs/issues/245519
          ];
        });

```

I tried this without success, also as a `buildInput`/`nativeBuildInput` for the shell itself, but the error is always the same.

@SomeoneSerge if you can do a setup for poetry python (or pip) without poetry2nix reliably, I would be glad to see an example working for LLM libs.
