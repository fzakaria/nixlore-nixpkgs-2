From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okta-aws-cli: init at version 1.0.1
Date: Tue, 16 May 2023 00:00:39 +0000
Message-ID: <232097.rc1194465305@nixpkgs.nixlore.dev>
In-Reply-To: <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
References: <232097@nixpkgs.nixlore.dev> <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232097#discussion_r1194465305
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/okta-aws-cli/default.nix b/pkgs/tools/admin/okta-aws-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo   = "okta-aws-cli";
> +    rev    = "v${version}";
> +    sha256 = "1qlc04fydcqnifbhrzdw63wq3ndzsyzp4s1bdvfhvizbhdi03mpp";
> +  };
> +
> +  vendorSha256 = "1gzaadpf9zrci7yv88f434mvc7gralb7dj6wl6r4vsv3qk291680";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];

You should be using ldflags instead of buildFlagsArray. Example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/glow/default.nix
