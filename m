From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Sun, 07 Aug 2022 13:54:55 +0000
Message-ID: <185039.rc939671875@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939671875
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +        description = "Runners to orchestrate a high-availability PostgreSQL";
> +
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +
> +        script = ''
> +          ${concatStringsSep "\n" (attrValues (mapAttrs (name: path: "export ${name}=\"$(<'${path}')\"") cfg.environmentFiles))}
> +          ${patroni}/bin/patroni ${configFile}

```suggestion
          exec ${patroni}/bin/patroni ${configFile}
```
no need to keep the script shell around
