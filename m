From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 03:53:27 +0000
Message-ID: <188272.rc961265891@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc955011704@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc955011704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961265891
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trillian/gomod2nix.toml b/pkgs/tools/misc/trillian/gomod2nix.toml
> @@ -0,0 +1,167 @@
> +schema = 3
> +subPackages = ["cmd/trillian_log_server", "cmd/trillian_log_signer", "cmd/createtree", "cmd/deletetree", "cmd/updatetree"]

For one it serves to reduce the build time closure size.
We don't actually need everything in the root level go.mod and by making the generator aware of what needs to be built we only need to pull in the actually required subset of dependencies.
