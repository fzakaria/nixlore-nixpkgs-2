From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pantheon 7 updates 2022-05-26
Date: Thu, 26 May 2022 11:28:24 +0000
Message-ID: <174714.rc882573309@nixpkgs.nixlore.dev>
In-Reply-To: <174714.patch.a15a4f723668@nixpkgs.nixlore.dev>
References: <174714@nixpkgs.nixlore.dev> <174714.patch.a15a4f723668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174714#discussion_r882573309
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix b/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
> @@ -1,66 +1,50 @@
> [...]
> +    sha256 = "sha256-bxOy9VivpgL4xXJhDF7K/gpq9zcCFIJFfRpG7QC8svE=";
>    };
>  
> -  patches = [
> -    (substituteAll {
> -      src = ./fix-paths.patch;
> -      appcenter = appcenter;
> -    })

I later found that there is no need to patch this because it first checks whether appcenter is in $PATH and will not display AppCenterView when appcenter is not found. It make no sense to pass appcenter to the wrapper since the app handle the case (without appcenter installed) well and appcenter is not part of the default Pantheon installation you will just get some useless options if you don't actually use appcenter.

https://github.com/elementary/onboarding/blob/7.0.0/src/MainWindow.vala#L89
