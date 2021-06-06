From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 16:22:37 +0000
Message-ID: <125959.rc646155176@nixpkgs.nixlore.dev>
In-Reply-To: <125959.rc646151104@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev> <125959.rc646151104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#discussion_r646155176
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/graphene.nix b/nixos/tests/installed-tests/graphene.nix
> @@ -2,4 +2,8 @@
>  
>  makeInstalledTest {
>    tested = pkgs.graphene;
> +
> +  testConfig = {
> +    environment.systemPackages = with pkgs; [ python3 ];

I can always use the same manual patching as https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/graphene/default.nix#L64. That's probably cleaner than adding the dependency in the test.
