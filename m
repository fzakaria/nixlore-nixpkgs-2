From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Sun, 23 Jul 2023 22:24:18 +0000
Message-ID: <243518.rc1271568110@nixpkgs.nixlore.dev>
In-Reply-To: <243518.rc1271557730@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev> <243518.rc1271557730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#discussion_r1271568110
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,6 +1,15 @@
> [...]
>  
>  let
> +  meta = with lib; {
> +    description = "Temporal CLI";
> +    homepage = "https://temporal.io";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aaronjheng ];
> +    mainProgram = "temporal";

Yes, but `pname != "temporal"`
