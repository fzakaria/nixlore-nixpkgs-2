From: "SajjadPourali" <SajjadPourali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] narrowlink: init at 0.1.4
Date: Fri, 18 Aug 2023 01:57:02 +0000
Message-ID: <248723.rc1297907304@nixpkgs.nixlore.dev>
In-Reply-To: <248723.rc1296498976@nixpkgs.nixlore.dev>
References: <248723@nixpkgs.nixlore.dev> <248723.rc1296498976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248723#discussion_r1297907304
X-GitHub-Login: SajjadPourali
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

I think the failure is due to using Apple SDK 10 instead of 11. Please take a look at this issue for more info: https://github.com/GuillaumeGomez/sysinfo/issues/915

------

For the tag/release, does https://github.com/narrowlink/narrowlink/releases/tag/Nightly works for you? It might take a bit time for the actual release.
