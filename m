From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 11:23:35 +0000
Message-ID: <192285.rc1049522504@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049096955@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049096955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049522504
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +        # The run‐time directory is preserved as it is managed by the akkoma-config.service unit.
> +        RuntimeDirectory = "akkoma";
> +        RuntimeDirectoryPreserve = true;
> +
> +        StateDirectory = "akkoma akkoma/static akkoma/uploads";
> +        StateDirectoryMode = "0700";
> +
> +        BindReadOnlyPaths = mkMerge [

Akkoma will actually use `${staticDir}` for mutable state.
