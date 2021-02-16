From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use nodejs v12
Date: Tue, 16 Feb 2021 11:45:26 +0000
Message-ID: <113270.rc576761607@nixpkgs.nixlore.dev>
In-Reply-To: <113270.patch.b3b50a8a782c@nixpkgs.nixlore.dev>
References: <113270@nixpkgs.nixlore.dev> <113270.patch.b3b50a8a782c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113270#discussion_r576761607
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -450,7 +450,9 @@ in {
>          else { PORT = toString(cfg.streamingPort); }
>        );
>        serviceConfig = {
> -        ExecStart = "${pkgs.nodejs-slim}/bin/node streaming";
> +        # With nodejs v14 the streaming endpoint breaks. Need migrate to uWebSockets.js or similar.
> +        # https://github.com/tootsuite/mastodon/issues/15184
> +        ExecStart = "${pkgs.nodejs-slim-12_x}/bin/node streaming";

Good catch, but I don't like the duplication of both comments and code here. I see myself updating nodejs in the future and forgetting about one of the occurences. Maybe we could add a script like `run-streaming.sh` in the package, that executes `streaming` with the current nodejs version? This way the wouldn't need to reference nodejs in the module.
