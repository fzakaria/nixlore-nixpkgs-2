From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Fri, 15 Jan 2021 14:59:26 +0000
Message-ID: <105739.rc558362621@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r558362621
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -40,7 +40,7 @@ in
>  
>        enableDocker = mkOption {

I'm not even sure that having this open is that useful. It seems to give the illusion that a user only need set this to `true` to allow nomad to launch containers, and that isn't the case. You have to enable to docker task driver plugin.

I think we either remove this option altogether, or we have to add a `client.enabled = true` option (and then probably a `server.enabled = true` option) and then we have to enable the plugin.

Unfortunately, that still probably won't be enough. Users will want to be able to launch containers using images from a private registry, in which case we'd basically have to replicate the nomad client config structure here. Of course, when people see that option they might start expecting that other config options can be set in the same way and before long we've replicated the entire nomad client and server configuration structs here!

I propose that we leave this option out to avoid confusion.
