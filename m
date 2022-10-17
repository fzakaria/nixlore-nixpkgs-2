From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dendrite: Cleanup options, add global database option
Date: Mon, 17 Oct 2022 11:53:31 +0000
Message-ID: <195376.rc996966189@nixpkgs.nixlore.dev>
In-Reply-To: <195376.rc996659149@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev> <195376.rc996659149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376#discussion_r996966189
X-GitHub-Login: winterqt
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

Looking at it again, the default within Dendrite works fine for us because we set the working directory appropriately, so the default without this option definition is the same that it currently is. (Default in dendrite is `./searchindex`.)

I'm fine with dropping the search section entirely if that would be best, since all the defaults work for us.
