From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hop-cli: 0.2.35 -> 0.2.52
Date: Tue, 25 Jul 2023 20:12:56 +0000
Message-ID: <245296.rc1274065129@nixpkgs.nixlore.dev>
In-Reply-To: <245296.rc1273118228@nixpkgs.nixlore.dev>
References: <245296@nixpkgs.nixlore.dev> <245296.rc1273118228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245296#discussion_r1274065129
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/hop-cli/default.nix b/pkgs/tools/admin/hop-cli/default.nix
> @@ -10,16 +10,22 @@
> [...]
> -  cargoHash = "sha256-HEUsyboZQ4j5IEOqiWEBSlJqmaNDHPg1kstnM9AgZBo=";
> +  cargoHash = "sha256-ePUlw4UzsQ2lNuJ5g5OAYh6nKTIoHdDMb34Jzuqtas8=";
> +
> +  postPatch = ''
> +      # This test fails on read-only filesystems
> +      substituteInPlace src/commands/volumes/utils.rs \
> +        --replace '#[tokio::test]' '#[tokio::test] #[ignore]'
> +    '';

Thanks @Janik-Haag I've updated to use this approach.
