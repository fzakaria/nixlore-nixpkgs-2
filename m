From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 29 Dec 2021 00:09:57 +0000
Message-ID: <133984.rc776109202@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc729512700@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc729512700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776109202
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +138,1212 @@ in
> [...]
> +            '';
> +            type = types.str;
> +            default = "localhost:8080";
> +          };
> +          buildlogs = mkOption {
> +            description = "Path to write build logs.";
> +            type = types.str;
> +            default = "/var/log/sourcehut/buildsrht";

Hmm, you're likely using an old version of this PR because [I fixed an error like this previously](https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-983364087) and the path is now `/var/log/sourcehut/buildsrht-worker`.
