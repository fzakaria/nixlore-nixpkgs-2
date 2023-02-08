From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 08 Feb 2023 19:55:33 +0000
Message-ID: <175000.rc1100611811@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100611811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +        # Note that we copy config files from the nix store instead of symbolically linking them
> +        # because otherwise X-Pack Security will raise the following exception:
> +        # java.security.AccessControlException:
> +        # access denied ("java.io.FilePermission" "/var/lib/opensearch/config/opensearch.yml" "read")
> +
> +        cp ${opensearchYml} ${configDir}/opensearch.yml
> +        cat ${configDir}/opensearch.yml

```suggestion
```
looks like debugging code to me. This could also leak secrets into logs.
