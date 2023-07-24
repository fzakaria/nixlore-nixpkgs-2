From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:55:36 +0000
Message-ID: <244941.rc1272747199@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272676029@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272676029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272747199
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1018,58 +271,99 @@ in
> [...]
> +        serviceConfig = {
> +          User = name;
> +          Group = name;
> +
> +          Restart = "always";
> +          ExecStart = "${cfg.package}/bin/hedgedoc";
> +          RuntimeDirectory = [ name ];
> +          StateDirectory = [ name ];

I think it will be even more problematic not to use them in this case. They were like this before this change, and people with older state versions than 21.03 will have their program suddenly break if we change them. I think we should plan a change to clean up the name duality, but I don't plan to do it here.
