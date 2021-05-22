From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 09:39:20 +0000
Message-ID: <123896.rc637381189@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc637346008@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc637346008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637381189
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mjolnir.nix b/nixos/modules/services/misc/mjolnir.nix
> @@ -0,0 +1,438 @@
> [...]
> +        ''fs.readFileSync("${cfg.pantalaimon.passwordFile}").toString();''
> +        else
> +        ''"${cfg.pantalaimon.password}";''
> +      else
> +        "null;"
> +    }
> +
> +    module.exports = {

I'm now defining only the basic settings which need to be set to use the basic functionality. All other settings can be set via a `settings` attribute.

With this change I could replace the custom patch to load a config from a path from the environment by placing a merged config of

- the default.yaml of mjolnir
- the basic settings defined by the module

in `config/default.yaml`.
