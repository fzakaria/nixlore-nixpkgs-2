From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.9.1 -> 0.9.4
Date: Mon, 07 Jun 2021 15:28:11 +0000
Message-ID: <125653.rc646701931@nixpkgs.nixlore.dev>
In-Reply-To: <125653.rc645645866@nixpkgs.nixlore.dev>
References: <125653@nixpkgs.nixlore.dev> <125653.rc645645866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125653#discussion_r646701931
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -38,22 +38,25 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> -  # Skip "edit" when running "cargo test", since this test case needs "cat" and "vim".
> -  # Skip "choose" when running "cargo test", since this test case needs "fzf".
> -  checkFlags = [ "--skip=choose" "--skip=edit" ];
> +  checkFlags = [
> +    "--skip=choose" # test case needs "cat" and "vim"
> +    "--skip=edit" # test case needs "fzf"

So `Command` isn't able to run `vim` even though I've verified it's in the PATH. I'm guessing it falls back to use `/usr/bin/env` or `which` to find where `vim` is (which doesn't exist in the sandbox).
This isn't an issue when using `just` outside of the sandbox. It cant be resolved by patching the test and I don't really want to be patching the source code just for the check phase with: `"s@.unwrap_or_else(|| \"vim\".into());@.unwrap_or_else(|| \"${coreutils}/bin/cat\".into());@g" (patching it for `${vim}/bin/vim` just hangs)`, it's probably best to just skip `edit` with more detailed explanation

https://github.com/casey/just/blob/0a9ffd7a7b1e423e8ae5cee08427a416c957644f/src/config.rs#L686-L691

It's a similar problem for the chooser not being able to find `fzf`. It can be resolved with `export JUST_CHOOSER="${coreutils}/bin/cat"` as there's no test that forces the run of the fallback value.

(As a note if I feed it `export JUST_CHOOSER="${fzf}/bin/fzf"` it doesn't like it and fails with error code 2 `stderr: inappropriate ioctl for device`, probably also due to the sandbox too?)
