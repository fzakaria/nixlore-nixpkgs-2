From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Thu, 25 Aug 2022 14:14:32 +0000
Message-ID: <188272.rc955024327@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc955011756@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc955011756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r955024327
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trillian/gomod2nix.toml b/pkgs/tools/misc/trillian/gomod2nix.toml
> @@ -0,0 +1,167 @@
> +schema = 3
> +subPackages = ["cmd/trillian_log_server", "cmd/trillian_log_signer", "cmd/createtree", "cmd/deletetree", "cmd/updatetree"]
> +goPackagePath = "github.com/google/trillian"

There is no `src` attribute explicitly being set. 
The `goPackagePath` is there so the derivation knows which sources to select for the `src` attribute.

You could separate the `src` if you wanted to and do the whole manual hash update dance, nothing stops you from doing that but that will leave you without an update script.
