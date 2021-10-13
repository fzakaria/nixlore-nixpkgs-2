From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 21:06:55 +0000
Message-ID: <141549.rc728447774@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728400214@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728400214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728447774
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -52,6 +53,20 @@ in
>            '';
>        };
>  
> +    daemonConfig =

The daemon part makes sense. Some refactorings are still an option:

Ideally these may be removed (or moved to daemon.settings):

* liveRestore -> daemon.settings."live-restore"
* storageDriver -> daemon.settings."storage-driver"
* logDriver -> daemon."log-driver"

`enableNvidia` and `storageDriver` do more than just set a configuration value, so it makes sense to keep these. Moving them also makes sense though:

* enableNvidia -> daemon.enableNvidia
* storageDriver -> daemon.storageDriver

The options in `virtualisation.docker` that is still left are the ones under `autoPrune`, which makes sense to keep calling it `virtualisation.docker.autoPrune` (not move it under daemon).

If it's beneficial to incorporate these changes into this PR, let me know.
