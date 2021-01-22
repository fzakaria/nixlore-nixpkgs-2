From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Fri, 22 Jan 2021 15:22:28 +0000
Message-ID: <110270.rc562705400@nixpkgs.nixlore.dev>
In-Reply-To: <110270.patch.345145db4121@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev> <110270.patch.345145db4121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#discussion_r562705400
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-cgit.nix b/nixos/tests/nginx-cgit.nix
> @@ -0,0 +1,94 @@
> [...]
> +          cat /tmp/test-repo/test.txt
> +          """
> +      )
> +      assert text == "Hello world!", "Defective clone from cgit"
> +    '';
> +  });
> +
> +  "location" = import <nixpkgs/nixos/tests/make-test-python.nix> ({ lib, ... }: {

```suggestion
  "location" = import ./make-test-python.nix ({ lib, ... }: {
```
