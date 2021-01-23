From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Sat, 23 Jan 2021 15:59:42 +0000
Message-ID: <109761.rc563168401@nixpkgs.nixlore.dev>
In-Reply-To: <109761.rc560340349@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.rc560340349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r563168401
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
> [...]
>        };
>  
> +      settingsFiles = mkOption {
> +        type = types.listOf (types.oneOf [ types.path types.str ]);
> +        default = [];
> +        description = ''
> +          Additional settings files used to configure nomad. These files
> +          will be watched for changes.

I did consider implementing such restarts for #108411, but I left it out of scope because it was a bit complicated and it would delay progress because of that.
It can be done with systemd `path` units but it's tricky to get right. You could document the current behavior in this PR and improve it in a follow-up PR if you like.
