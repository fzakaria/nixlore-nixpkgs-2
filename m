From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/k3s: Update service to match upstream
Date: Mon, 16 Nov 2020 04:23:45 +0000
Message-ID: <103228.rc523892718@nixpkgs.nixlore.dev>
In-Reply-To: <103228.patch.0b7c8b92f4a3@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev> <103228.patch.0b7c8b92f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228#discussion_r523892718
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -87,6 +88,10 @@ in
>          Delegate = "yes";
>          Restart = "always";
>          RestartSec = "5s";
> +        LimitNOFILE = 1048576;

For context, these were removed based on a review on the original PR here: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r409353255

I'm still mildly in favor of having them here, but @nlewo might feel more strongly that they shouldn't be here by default.
