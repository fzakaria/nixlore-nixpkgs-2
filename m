From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Mon, 18 Jan 2021 21:46:22 +0000
Message-ID: <109761.rc559807108@nixpkgs.nixlore.dev>
In-Reply-To: <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r559807108
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
>          '';
>        };
>  
> +      settingsFiles = mkOption {

I almost feel like it'd be preferable to just allow users to set a `configDir` and let nomad just read all the files in there as configs. Instead of making uses write the config imperatively but then come here and declare the file as valid declaratively.

In other words, if we're going to provide a declarative escape hatch, let's make it nicer to use by not burdening it with declarative boilerplate.

Curious to hear what @aanderse and @nh2 think.
