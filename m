From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Mon, 26 Feb 2024 13:09:49 +0000
Message-ID: <259891.rc1502588247@nixpkgs.nixlore.dev>
In-Reply-To: <259891.patch.3a6c79cff6aa@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev> <259891.patch.3a6c79cff6aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#discussion_r1502588247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -175,6 +175,31 @@ in
>          "Use services.xserver.fontPath instead of useXFS")
>        (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
>          "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
> +      (lib.mkRenamedOptionModuleWith {

Anyone has an idea why this is only triggering when I disable xserver? Is this overwritten when another module sets the to option?
