From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Tue, 03 Oct 2023 09:03:31 +0000
Message-ID: <250792.rc1343765087@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.2295751a5ad9@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.2295751a5ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1343765087
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rkvm/default.nix b/pkgs/tools/misc/rkvm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -Dm444 example/client.toml "$out/etc/rkvm/client.example.toml"
> +
> +    wrapProgram $out/bin/rkvm-certificate-gen --prefix PATH : ${lib.makeBinPath [ openssl ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Virtual KVM switch for Linux machines";
> +    homepage = "https://github.com/htrefil/rkvm";

Just an extra attribute.

```suggestion
    homepage = "https://github.com/htrefil/rkvm";
    changelog = "https://github.com/htrefil/rkvm/releases/tag/${version}";
```
