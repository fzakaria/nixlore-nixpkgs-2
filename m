From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Wed, 13 Oct 2021 13:32:43 +0000
Message-ID: <141497.rc728067489@nixpkgs.nixlore.dev>
In-Reply-To: <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r728067489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "nsxiv";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1na7f0hpc9g04nm7991gzaqr5gkj08n2azx833hgxcm2w1pnn1bk";
> +  };
> +
> +  configFile = optionalString (conf!=null) (builtins.toFile "config.def.h" conf);
> +  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";

```suggestion
  configFile = optionalString (conf != null) (builtins.toFile "config.def.h" conf);
  preBuild = optionalString (conf != null) "cp ${configFile} config.def.h";
```
