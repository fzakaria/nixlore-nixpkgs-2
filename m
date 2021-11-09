From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python: Avoid infinite recursion in node definitions
Date: Tue, 09 Nov 2021 12:23:49 +0000
Message-ID: <144110.rc745566020@nixpkgs.nixlore.dev>
In-Reply-To: <144110.patch.339bc4bed4f5@nixpkgs.nixlore.dev>
References: <144110@nixpkgs.nixlore.dev> <144110.patch.339bc4bed4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144110#discussion_r745566020
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -256,16 +242,18 @@ rec {
> [...]
>        driver = setupDriverForTest {
> -        inherit testScript enableOCR skipLint passthru;
> +        inherit enableOCR skipLint passthru;
> +        testScript = mkTestScript pkgs.qemu_test;
>          testName = name;
>          qemu_pkg = pkgs.qemu_test;
> -        nodes = nodes pkgs.qemu_test;
> +        nodes = nodes pkgs.qemu_test true;

It would be best if the `testScript` could reuse this `nodes` value instead; only invoking the configs an extra time, when `lib.any (n: n.config.virtualisation.useNixStoreImage) nodes`.
