From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:08:17 +0000
Message-ID: <250792.rc1345861714@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1335140468@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1335140468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345861714
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rkvm/default.nix b/pkgs/tools/misc/rkvm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -Dm444 example/server.toml "$out/etc/rkvm/server.example.toml"
> +    install -Dm444 example/client.toml "$out/etc/rkvm/client.example.toml"
> +
> +    wrapProgram $out/bin/rkvm-certificate-gen --prefix PATH : ${lib.makeBinPath [ openssl ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Virtual KVM switch for Linux machines";

I think the _"A "_ is gunk when you're trying to read a `nix search` to find something suitable (:
