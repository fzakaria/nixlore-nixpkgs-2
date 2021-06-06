From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 16:06:07 +0000
Message-ID: <125959.rc646153140@nixpkgs.nixlore.dev>
In-Reply-To: <125959.rc646151104@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev> <125959.rc646151104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#discussion_r646153140
X-GitHub-Login: jtojnar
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

Turns out the test does not actually even work since pygobject is missing too: https://github.com/ebassi/graphene/blob/a28aacb00a103ac616374c025406f629ed6a5289/tests/introspection.py#L33
