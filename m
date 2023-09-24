From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Sun, 24 Sep 2023 07:53:41 +0000
Message-ID: <250792.rc1335140468@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.2295751a5ad9@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.2295751a5ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1335140468
X-GitHub-Login: jian-lin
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

nitpicking
```suggestion
    description = "A virtual KVM switch for Linux machines";
```
