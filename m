From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Fri, 28 Oct 2022 23:40:46 +0000
Message-ID: <198317.rc1008579774@nixpkgs.nixlore.dev>
In-Reply-To: <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1008579774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,59 @@
> [...]
> +            PathChanged = "/etc/${key}.d";
> +          };
> +        };
> +        services."dotd-${normalizedKey}-watcher" = {
> +          inherit (item) enable;
> +          script = ''
> +            echo "Reacting to file change..."
> +            systemctl restart "dotd-${normalizedKey}" || true

```suggestion
            systemctl restart "dotd-${normalizedKey}"
```
Shouldn't this fail here?
