From: "bobbbay" <bobbbay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 06 Jan 2022 14:24:56 +0000
Message-ID: <129426.rc779582530@nixpkgs.nixlore.dev>
In-Reply-To: <129426.patch.7ee3b40c6504@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.patch.7ee3b40c6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r779582530
X-GitHub-Login: bobbbay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vault/keys.nix b/nixos/modules/security/vault/keys.nix
> @@ -0,0 +1,420 @@
> [...]
> +
> +with lib;
> +let
> +  formatConsulParams = attrs: (concatStringsSep " " (
> +    flip mapAttrsToList attrs (key: value: ("\"${key}=${value}\""))
> +  ));
> +
> +  backendToDefName = backend: if (backend == "kv") then "secret" else backend;

Is this necessary? What if you inlined this to L20?
