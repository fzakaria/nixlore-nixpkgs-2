From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Mon, 05 Dec 2022 23:04:54 +0000
Message-ID: <202408.rc1040195378@nixpkgs.nixlore.dev>
In-Reply-To: <202408.rc1039849819@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.rc1039849819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1040195378
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -461,14 +535,20 @@ in {
>      };
>    };
>  
> -  config = lib.mkIf cfg.enable {
> +  config = lib.mkIf cfg.enable (lib.attrsets.recursiveUpdate {

ah, i didn't know about `lib.mkMerge`, i'll give that a try
