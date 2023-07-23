From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sun, 23 Jul 2023 10:10:24 +0000
Message-ID: <230196.rc1271419534@nixpkgs.nixlore.dev>
In-Reply-To: <230196.patch.047fa8dbdfc3@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev> <230196.patch.047fa8dbdfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#discussion_r1271419534
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -51,25 +53,91 @@ let
> [...]
> +      }.${conf_type};
> +      # The API's id naming is slightly different for devices and folders
> +      GET_IdAttrName = {
> +        devices = "deviceID";
> +        folders = "id";
> +      }.${conf_type};
> +      # All URLs and curl commands are based on: https://docs.syncthing.net/rest/config.html
> +      baseAddress = "${cfg.guiAddress}/rest/config/${conf_type}";

not sure if building one attrset per device/folder would be more readable?
so I mean something like { devices = { new_conf_IDs = deviceIds; override = cfg.overrideDevices ...
