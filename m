From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 00:49:59 +0000
Message-ID: <192285.rc1049109724@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049096955@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049096955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049109724
X-GitHub-Login: robryk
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

Ah, I see now.

Hm~~ I think this might be *very* confusing for debugging: these bind mounts will be visible for the service only, so people might be very confused by akkoma running even though these things are "missing". This is a reason why I think we should prefer a symlink.

I've added another comment asking about whether akkoma will actually write to `${staticDir}`. If not, might we just point it at a store directory?
