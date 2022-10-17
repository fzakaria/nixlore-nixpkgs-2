From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dendrite: Cleanup options, add global database option
Date: Mon, 17 Oct 2022 06:35:28 +0000
Message-ID: <195376.rc996659149@nixpkgs.nixlore.dev>
In-Reply-To: <195376.patch.8bd4077f8d82@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev> <195376.patch.8bd4077f8d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376#discussion_r996659149
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
> @@ -196,7 +196,7 @@ in
>            };
>          };
>          options.sync_api.search = {
> -          enable = lib.mkEnableOption (lib.mdDoc "Dendrite's full-text search engine");
> +          enabled = lib.mkEnableOption (lib.mdDoc "Dendrite's full-text search engine");
>            index_path = lib.mkOption {
>              type = lib.types.str;
>              default = "${workingDir}/searchindex";

Do you see value in having this value for `index_path` being set? Or has it a good value already set by default? Other than that, we could also think about dropping the sync api search.
