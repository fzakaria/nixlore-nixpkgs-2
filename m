From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-spy: fix build
Date: Wed, 10 May 2023 05:42:52 +0000
Message-ID: <230863.rc1189382612@nixpkgs.nixlore.dev>
In-Reply-To: <230863.rc1188854863@nixpkgs.nixlore.dev>
References: <230863@nixpkgs.nixlore.dev> <230863.rc1188854863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230863#discussion_r1189382612
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
> @@ -48,6 +48,8 @@ rustPlatform.buildRustPackage rec {
>    checkFlags = [
>      # thread 'python_data_access::tests::test_copy_string' panicked at 'called `Result::unwrap()` on an `Err`
>      "--skip=python_data_access::tests::test_copy_string"
> +    # panicked at 'called `Result::unwrap()` on an `Err` value: failed to get os threadid
> +    "--skip=test_thread_reuse"

This will include `aarch64-linux`.
