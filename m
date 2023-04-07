From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add assertion for only allowing one sidekiq scheduler queue
Date: Fri, 07 Apr 2023 09:41:19 +0000
Message-ID: <225005.rc1160586019@nixpkgs.nixlore.dev>
In-Reply-To: <225005.rc1159941698@nixpkgs.nixlore.dev>
References: <225005@nixpkgs.nixlore.dev> <225005.rc1159941698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225005#discussion_r1160586019
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -513,6 +513,17 @@ in {
> [...]
> +      {
> +        assertion = 1 == builtins.length
> +          (lib.mapAttrsToList
> +            (_: v: builtins.elem "scheduler" v.jobClasses || v.jobClasses == [ ])
> +            cfg.sidekiqProcesses);
> +        message = ''
> +          There can be only one Sidekiq queue in
> +          <option>services.mastodon.sidekiqProcesses</option> with jobClass

Good to know! I removed the `<option>` tag.
