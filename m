From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Tue, 27 Dec 2022 12:51:44 +0000
Message-ID: <203932.rc1057661920@nixpkgs.nixlore.dev>
In-Reply-To: <203932.patch.112fa9293858@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev> <203932.patch.112fa9293858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#discussion_r1057661920
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +builtins.mapAttrs (pname: { doCheck ? true, mainProgram ? pname, subPackages }: buildGoModule rec {
> +  inherit pname;
> +  version = "3.24.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "projectcalico";
> +    repo = pname;

These sources cannot be downloaded because repository was unified at https://github.com/projectcalico/calico. `nixpkgs-review` fails for me because of that.
