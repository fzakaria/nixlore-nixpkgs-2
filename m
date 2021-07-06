From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Tue, 06 Jul 2021 20:44:43 +0000
Message-ID: <119200.rc664866252@nixpkgs.nixlore.dev>
In-Reply-To: <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r664866252
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -77,6 +157,16 @@ in
>          '';
>        };
>  
> +      preferNixConfig = mkOption {

I'm not sure if I like this. It seems like this just overrides the config at server startup so you can still configure things differently in the web UI but you will suddenly loose settings then. I understand that you actively need to enable it but I don't know if we really need/want this except maybe If you are using this.
