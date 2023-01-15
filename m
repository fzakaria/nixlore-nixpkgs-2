From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Sun, 15 Jan 2023 12:31:13 +0000
Message-ID: <210078.rc1070580966@nixpkgs.nixlore.dev>
In-Reply-To: <210078.rc1067743598@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev> <210078.rc1067743598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#discussion_r1070580966
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -94,10 +39,16 @@ rec {
>      inherit (deps.oil) oildev;
>      inherit (deps) configargparse;
>      inherit resholve-utils;
> +    # used only in tests
> +    resholveForTests = resholveForUtils;

Needed to pass `resholve` as argument for `resholve.nix`, but it is working fine with the change.
