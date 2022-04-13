From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.4.0 -> 2022.4.1 + fix tests for linux
Date: Wed, 13 Apr 2022 09:26:59 +0000
Message-ID: <167419.rc849275025@nixpkgs.nixlore.dev>
In-Reply-To: <167419.patch.3c981e0ad329@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev> <167419.patch.3c981e0ad329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419#discussion_r849275025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -1,22 +1,35 @@
> [...]
> -
>    ldflags = [ "-X main.Version=${version}" ];
>  
> +  preCheck = ''
> +    # Workaround for: sshgen_test.go:74:
> +    #   mkdir /homeless-shelter/.cloudflared: no such file or directory
> +
> +    export HOME="''$(mktemp -d)";

```suggestion
    # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
    export HOME="$(mktemp -d)";
```
thats pretty common.
