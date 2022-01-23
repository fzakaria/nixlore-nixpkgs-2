From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] prometheus: 2.30.3 -> 2.33.3
Date: Sun, 23 Jan 2022 21:27:06 +0000
Message-ID: <156078.rc790333189@nixpkgs.nixlore.dev>
In-Reply-To: <156078.rc790208189@nixpkgs.nixlore.dev>
References: <156078@nixpkgs.nixlore.dev> <156078.rc790208189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156078#discussion_r790333189
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -1,97 +1,68 @@
> [...]
> -    inherit (stdenv.hostPlatform) system;
> -  };
> -  webuiNode = import ./webui/webui {
> -    inherit pkgs;
> -    nodejs = nodejs-14_x;
> -    inherit (stdenv.hostPlatform) system;
> -  };
> +  webuiWorkspace = yarn2nix-moretea.mkYarnWorkspace {

Oh. Yep, should have looked at what `mkYarnWorkspace` is doing internally. My assumption was it just needs the lockfile... Guess we have to vendor the package.json too if we go this route.
