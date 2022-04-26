From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: remove
Date: Tue, 26 Apr 2022 14:33:00 +0000
Message-ID: <170423.rc858790416@nixpkgs.nixlore.dev>
In-Reply-To: <170423.patch.8a76ec108128@nixpkgs.nixlore.dev>
References: <170423@nixpkgs.nixlore.dev> <170423.patch.8a76ec108128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170423#discussion_r858790416
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -283,6 +283,7 @@ mapAliases ({
>    dbus_libs = throw "'dbus_libs' has been renamed to/replaced by 'dbus'"; # Converted to throw 2022-02-22
>    dbus_tools = throw "'dbus_tools' has been renamed to/replaced by 'dbus.out'"; # Converted to throw 2022-02-22
>    dbvisualizer = throw "dbvisualizer has been removed from nixpkgs, as it's unmaintained"; # Added 2020-09-20
> +  dd-agent = throw "dd-agent has been removed in favor of the newer datadog-agent"; # Added 2022-04-26

Similar to this, you'll want something in nixos/modules/... using mkRemovedOptionModule to give a better error message when configs are using the old services.dd-agent options. Either put it in the datadog-agent module .nix file, or in rename.nix with other deprecated modules (I don't know which of the two is more idiomatic, I suspect either is fine).
