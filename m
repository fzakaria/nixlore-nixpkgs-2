From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:52:12 +0000
Message-ID: <244941.rc1272744296@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272686310@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272686310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272744296
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> +            default = "/var/lib/${name}/uploads";
> +            description = mdDoc ''
> +              Uploads directory
> +
> +              ::: {.note}
> +                Needs to be persistent when you set {option}`imageUploadType` to `filesystem`,
> +                which it is by default
> +              :::

I took it from the official config. I guess it is fine to remove, since we don't explicitly declare the other `*Path` options. I think that's why they added that comment to the official config in the first place.
