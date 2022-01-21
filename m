From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjfx17: init at 17.0.0.1+1
Date: Fri, 21 Jan 2022 07:30:35 +0000
Message-ID: <155746.rc789416518@nixpkgs.nixlore.dev>
In-Reply-To: <155746.patch.0db6f946fed2@nixpkgs.nixlore.dev>
References: <155746@nixpkgs.nixlore.dev> <155746.patch.0db6f946fed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155746#discussion_r789416518
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
> @@ -0,0 +1,116 @@
> [...]
> +    '';
> +
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    # Downloaded AWT jars differ by platform.
> +    outputHash = {
> +      x86_64-linux = "sha256-dV7/U5GpFxhI13smZ587C6cVE4FRNPY0zexZkYK4Yqo=";
> +      i686-linux = "0hx69p2z96p7jbyq4r20jykkb8gx6r8q2cj7m30pldlsw3650bqa";

```suggestion
      i686-linux = "sha256-Ci9QzOCaNnrBqEcygVE2/aE1p5dAZIL9kuea9MVNpkM=";
```

from 

```shell
nix hash to-sri sha256:0hx69p2z96p7jbyq4r20jykkb8gx6r8q2cj7m30pldlsw3650bqa
```
