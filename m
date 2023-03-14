From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 01:40:07 +0000
Message-ID: <220216.rc1134794386@nixpkgs.nixlore.dev>
In-Reply-To: <220216.patch.27f407b4bbaf@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.patch.27f407b4bbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1134794386
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tracee.nix b/nixos/tests/tracee.nix
> @@ -7,11 +7,11 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>        # require docker/dockerd
>        virtualisation.docker.enable = true;
>  
> -      environment.systemPackages = [
> +      environment.systemPackages = with pkgs; [

I'm not 100% sure but I think the goal is to reduce the use of `with`?
