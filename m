From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:47:22 +0000
Message-ID: <212328.rc1085973519@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085972942@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085972942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085973519
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/depot_tools/default.nix b/pkgs/development/tools/depot_tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    version = "git_revision:89ada246fcbf10f330011e4991d017332af2365b";
> +
> +    # Get from "cipd_client_version.digests" in depot_tools
> +    hashes = builtins.listToAttrs (map (line:
> +      let
> +        segments = builtins.split " +" line;
> +      in { name = builtins.head segments; value = lib.last segments; })
> +    (lib.filter (line: !(hasPrefix "#" line || line == "")) (splitString "\n" (readFile ./cipd_client_version.digests))));

That will not work.
