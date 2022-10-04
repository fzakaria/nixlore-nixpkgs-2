From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Tue, 04 Oct 2022 14:19:15 +0000
Message-ID: <172736.rc986930168@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.c36f929dee42@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.c36f929dee42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r986930168
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -431,5 +431,58 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>          docker.succeed("docker run --rm image-with-certs:latest test -r /etc/pki/tls/certs/ca-bundle.crt")
>          docker.succeed("docker image rm image-with-certs:latest")
>  
> +    with subtest("buildNixShellImage: Can build a basic derivation"):
> +        docker.succeed(
> +            "docker load --input='${examples.nix-shell-basic}'",

```suggestion
            "${examples.nix-shell-basic} | docker load",
```

See suggestions about `streamLayeredImage`.
