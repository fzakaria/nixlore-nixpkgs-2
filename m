From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Mon, 20 Sep 2021 12:33:51 +0000
Message-ID: <128984.rc712123121@nixpkgs.nixlore.dev>
In-Reply-To: <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r712123121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  preCheck = ''
> +    echo "nameserver 127.0.0.1" > resolv.conf
> +    export NIX_REDIRECTS=/etc/resolv.conf=$(realpath resolv.conf)
> +    export LD_PRELOAD=${libredirect}/lib/libredirect.so
> +  '';
> +  postCheck = ''
> +    unset NIX_REDIRECTS LD_PRELOAD
> +  '';

```suggestion
```
not required. We don't save the envs or something similar.
