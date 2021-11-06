From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update sandboxing mode
Date: Sat, 06 Nov 2021 15:43:39 +0000
Message-ID: <122695.rc744138373@nixpkgs.nixlore.dev>
In-Reply-To: <122695.patch.83a82edb67d8@nixpkgs.nixlore.dev>
References: <122695@nixpkgs.nixlore.dev> <122695.patch.83a82edb67d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122695#discussion_r744138373
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -541,7 +545,7 @@ in {
>          RuntimeDirectory = "mastodon-web";
>          RuntimeDirectoryMode = "0750";
>          # System Call Filtering
> -        SystemCallFilter = "~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ]);
> +        SystemCallFilter = [ ("~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ])) "@chown" "pipe" "pipe2" ];

It looks like `~@resources` isn't at upstreams [`mastodon-web.service`](https://github.com/mastodon/mastodon/blob/2251db42ec02e235ae99e5cec9e06564287dee16/dist/mastodon-web.service#L46).

Doesn't matter for this PR though, as you don't add it here.
