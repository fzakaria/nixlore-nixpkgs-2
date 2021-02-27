From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 13:38:47 +0000
Message-ID: <101071.rc584123208@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583118962@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583118962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584123208
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +    (lib.mkRemovedOptionModule [ "security" "apparmor" "profiles" ] "Please use the new option: `security.apparmor.policies'.")
> +    apparmor/includes.nix
> +    apparmor/profiles.nix
> +  ];
> +
> +  options = {
> +    security.apparmor = {
> +      enable = lib.mkEnableOption ''the AppArmor Mandatory Access Control system.

oh right, it is required when `"` is used but not with `''`
