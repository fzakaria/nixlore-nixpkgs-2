From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix multi-node test
Date: Sat, 29 Oct 2022 04:07:45 +0000
Message-ID: <198316.rc1008626960@nixpkgs.nixlore.dev>
In-Reply-To: <198316.patch.26a1bc4a49d8@nixpkgs.nixlore.dev>
References: <198316@nixpkgs.nixlore.dev> <198316.patch.26a1bc4a49d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198316#discussion_r1008626960
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -112,7 +112,7 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
>            enable = true;
>            role = "agent";
>            serverAddr = "https://192.168.1.3:6443";
> -          extraFlags = lib.toString [
> +          extraFlags = builtins.toString [

I think `lib.concatStringsSep " "` is more explicit, even though they both seem to do the same thing in this case. What do you think?
