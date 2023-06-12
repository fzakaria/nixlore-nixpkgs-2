From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Mon, 12 Jun 2023 23:20:32 +0000
Message-ID: <231684.rc1227333945@nixpkgs.nixlore.dev>
In-Reply-To: <231684.rc1227328295@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.rc1227328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1227333945
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/pretalx.nix b/nixos/tests/web-apps/pretalx.nix
> @@ -0,0 +1,37 @@
> [...]
> +    start_all()
> +
> +    pretalx.wait_for_unit("pretalx-web.service")
> +    pretalx.wait_for_unit("pretalx-worker.service")
> +
> +    pretalx.wait_until_succeeds("curl -q --fail http://talks.local/orga/")
> +
> +    pretalx.succeed("/var/lib/pretalx/pretalx-manage --help")

I wanted this to block, as exposing the management CLI is kinda important to set it up. I have some local changes that I still need to improve on.
