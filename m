From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Thu, 15 Aug 2024 02:22:22 +0000
Message-ID: <251598.rc1717795800@nixpkgs.nixlore.dev>
In-Reply-To: <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1717795800
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -277,6 +684,7 @@ in
>            StateDirectoryMode = "0700";
>            RuntimeDirectory = "kanidmd";
>            ExecStart = "${cfg.package}/bin/kanidmd server -c ${serverConfigFile}";
> +          ExecStartPost = lib.mkIf cfg.provision.enable postStartScript;

I'd prefer this to be in an external systemd unit that is after and requires kanidm.service. Benefits include dedicated journal and ability to re-run it.
