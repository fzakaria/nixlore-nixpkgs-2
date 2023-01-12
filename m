From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Thu, 12 Jan 2023 06:24:13 +0000
Message-ID: <210078.rc1067743598@nixpkgs.nixlore.dev>
In-Reply-To: <210078.patch.1d77a869046c@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev> <210078.patch.1d77a869046c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#discussion_r1067743598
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

Now that I am thinking about, probably just using `resholve = resholveForUtils` should work.

I will fix this later.
