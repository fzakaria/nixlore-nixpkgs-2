From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: load nix db if boot via bootloader
Date: Sat, 14 Jan 2023 17:03:27 +0000
Message-ID: <130383.rc1070345024@nixpkgs.nixlore.dev>
In-Reply-To: <130383.patch.0cdd514ee7df@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev> <130383.patch.0cdd514ee7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383#discussion_r1070345024
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -710,6 +710,7 @@ in {
>    victoriametrics = handleTest ./victoriametrics.nix {};
>    vikunja = handleTest ./vikunja.nix {};
>    virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
> +  vm = handleTest ./vm.nix {};

https://nixos.org/manual/nixos/unstable/index.html#sec-calling-nixos-tests says that one should use `runTest`, but this file tends to use `handleTest` -- which is preferable?
