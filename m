From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add assertion for only allowing one sidekiq scheduler queue
Date: Thu, 06 Apr 2023 15:15:22 +0000
Message-ID: <225005.rc1159941698@nixpkgs.nixlore.dev>
In-Reply-To: <225005.patch.431ccf26e49e@nixpkgs.nixlore.dev>
References: <225005@nixpkgs.nixlore.dev> <225005.patch.431ccf26e49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225005#discussion_r1159941698
X-GitHub-Login: pennae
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

assertion messages are plain text, not markdown or docbook. if anything you'd use ansi terminal escapes here, but please don't :D
