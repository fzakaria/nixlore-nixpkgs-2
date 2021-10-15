From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-web: 1.2.1 -> 1.3.0
Date: Fri, 15 Oct 2021 12:43:22 +0000
Message-ID: <141751.rc729783214@nixpkgs.nixlore.dev>
In-Reply-To: <141751.rc729781089@nixpkgs.nixlore.dev>
References: <141751@nixpkgs.nixlore.dev> <141751.rc729781089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141751#discussion_r729783214
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/protoc-gen-grpc-web.nix b/nixos/tests/protoc-gen-grpc-web.nix
> @@ -0,0 +1,14 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {
> +  name = "protoc-gen-grpc-web";
> +  meta.maintainers = with lib.maintainers; [ jk ];
> +
> +  machine = { pkgs, ... }: {

Is this starting a vm for 3 commands?
https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/bat.nix

Also I was hoping I could do an aarch64 test via the vm, and there's no tests so I thought it worth to add one. It's not just as simple as running `bin --help` because it doesn't respond and has to integrate with protoc

I can just move this test into a checkPhase and have it run in the sandbox if you think that's worth
