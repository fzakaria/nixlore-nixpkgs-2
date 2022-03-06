From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 06 Mar 2022 00:18:50 +0000
Message-ID: <162624.rc820161899@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820161899
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +        src = self.fetchPypi {
> +          inherit pname version;
> +          sha256 = "6e84edecc3a82f90d44ddee2ee2a2630d4994b8471816e226d2b771cda7ac4ca";
> +        };
> +      });
> +    };
> +  };

```suggestion
  };
  
  extraBuildInputs = plugins py.pkgs;
```

Then call plugins with the overriden package set. Concat that into propagatedBuildInputs instead of plugins.
