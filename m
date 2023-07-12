From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Wed, 12 Jul 2023 12:50:52 +0000
Message-ID: <241528.rc1261133303@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1261133303
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,147 @@
> [...]
> +    nix.settings = lib.mkIf cfg.persistDerivations {
> +      keep-outputs = true;
> +      keep-derivations = true;
> +    };
> +
> +    environment = {
> +      systemPackages =
> +        if cfg.loadInNixShell then [cfg.package]

Ok, I'm not going to do bikeshedding here, but the syntax is not the most optimal. Let's leave it like that for the moment.
