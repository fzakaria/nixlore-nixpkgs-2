From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 12:41:26 +0000
Message-ID: <236839.rc1226607952@nixpkgs.nixlore.dev>
In-Reply-To: <236839.rc1226547074@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.rc1226547074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226607952
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "deck";
> +  version = "1.22.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kong";
> +    repo = "deck";
> +    rev = "v${version}";
> +    sha256 = "sha256-BCx4bw+FrnH291sp52Dz+dc6cYtoLAt8fmdF6YbmgOE=";

This is a bit unexpected. 

I was following what I see in nixpkges repo and the apps that I checked use `sha256`.  For example [gum](https://github.com/NixOS/nixpkgs/blob/fae23133ebd9012b98ac56181cfcdcdd4d4ace00/pkgs/applications/misc/gum/default.nix#L4) and [k9s](https://github.com/NixOS/nixpkgs/blob/fae23133ebd9012b98ac56181cfcdcdd4d4ace00/pkgs/applications/networking/cluster/k9s/default.nix#L1).

I would love to do this the right way but I want to know where is the documentation to learn the right way?
