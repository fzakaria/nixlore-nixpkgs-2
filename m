From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gostatic: init at 2.35
Date: Sun, 24 Jul 2022 20:35:46 +0000
Message-ID: <182549.rc928309115@nixpkgs.nixlore.dev>
In-Reply-To: <182549.rc928163642@nixpkgs.nixlore.dev>
References: <182549@nixpkgs.nixlore.dev> <182549.rc928163642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182549#discussion_r928309115
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gostatic/default.nix b/pkgs/applications/misc/gostatic/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-9YCt9crLuYjd+TUXJyx/EAYIMWM5TD+ZyzLeu0RMxVc=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { attrPath = pname; };

That's true, but I think it is still good practice to have an passthru.updateScript because it documents how to update it, gives more control to the maintainers, and is potentially useful for other tools too.
