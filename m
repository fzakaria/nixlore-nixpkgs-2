From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] narrowlink: init at 0.1.4
Date: Thu, 17 Aug 2023 20:21:18 +0000
Message-ID: <248723.rc1297701171@nixpkgs.nixlore.dev>
In-Reply-To: <248723.rc1296498976@nixpkgs.nixlore.dev>
References: <248723@nixpkgs.nixlore.dev> <248723.rc1296498976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248723#discussion_r1297701171
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/narrowlink/default.nix b/pkgs/tools/networking/narrowlink/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock

@SajjadPourali can you please cut a release after the lock-file addition commit? That would make automating updating this package a bit simpler here. 

Also since you commented, do you have any idea why the build is failing on `x86_64-darwin` - build logs here - https://logs.ofborg.org/?key=nixos/nixpkgs.248723&attempt_id=d7ae30ff-d5b7-4cb0-9d55-884033c82973
