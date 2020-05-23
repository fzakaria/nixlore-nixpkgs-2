From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nextcloud: Add davfs2 example to the VM test
Date: Sat, 23 May 2020 22:16:50 +0000
Message-ID: <88721.rc429582404@nixpkgs.nixlore.dev>
In-Reply-To: <88721.patch.75e18ab32379@nixpkgs.nixlore.dev>
References: <88721@nixpkgs.nixlore.dev> <88721.patch.75e18ab32379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88721#discussion_r429582404
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -9,7 +9,23 @@ in {
>  
>    nodes = {
>      # The only thing the client needs to do is download a file.
> -    client = { ... }: {};
> +    client = { pkgs, ... }: {
> +      environment.systemPackages = [ pkgs.hello ];

I assume this isn't needed, right?
