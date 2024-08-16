From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 16 Aug 2024 01:26:14 +0000
Message-ID: <251598.rc1719178752@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1717795800@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1717795800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1719178752
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -277,6 +684,7 @@ in
>            StateDirectoryMode = "0700";
>            RuntimeDirectory = "kanidmd";
>            ExecStart = "${cfg.package}/bin/kanidmd server -c ${serverConfigFile}";
> +          ExecStartPost = lib.mkIf cfg.provision.enable postStartScript;

See comment below
