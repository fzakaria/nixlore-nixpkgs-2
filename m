From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Fri, 18 Feb 2022 17:03:02 +0000
Message-ID: <111946.rc810184721@nixpkgs.nixlore.dev>
In-Reply-To: <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev> <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#discussion_r810184721
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-spicified/default.nix b/pkgs/applications/audio/spotify-spicified/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +}:
> +
> +with lib;
> +
> +let
> +  # Helper functions
> +  pipeConcat = lists.foldr (a: b: a + "|" + b) "";
> +  lineBreakConcat = foldr (a: b: a + "\n" + b) "";

`lineBreakConcat =  list: lib.concatStringsSep "\n" list;`
You would have to add line `51`, `52`, `53` and `56` to a list.
