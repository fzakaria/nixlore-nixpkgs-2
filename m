From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 11:03:57 +0000
Message-ID: <220216.rc1135372473@nixpkgs.nixlore.dev>
In-Reply-To: <220216.rc1134794386@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.rc1134794386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1135372473
X-GitHub-Login: 06kellyjac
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

In this case it's pretty clear which values are coming from the `with pkgs;` because there's no other `with`s and it's over only this array/list
