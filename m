From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: init at 0.9.0
Date: Sat, 26 Nov 2022 12:29:28 +0000
Message-ID: <201531.rc1032781841@nixpkgs.nixlore.dev>
In-Reply-To: <201531.rc1032781270@nixpkgs.nixlore.dev>
References: <201531@nixpkgs.nixlore.dev> <201531.rc1032781270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201531#discussion_r1032781841
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/atlas/default.nix b/pkgs/development/tools/database/atlas/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorSha256 = "sha256-XjmXMj9EaRuqSqAgZdvi51gy2gMbwYk6/J40qbQH8CQ";
> +
> +  proxyVendor = true;
> +
> +  # subPackages = [ "cmd/atlas"] does not work
> +  preBuild = ''
> +    cd cmd/atlas
> +  '';

yeah, this is failing because there is a submodule with a workspace contained in cmd/atlas, so you must situate the module root here, not at the repo root
