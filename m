From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Fri, 13 Jan 2023 02:16:57 +0000
Message-ID: <210078.rc1068851468@nixpkgs.nixlore.dev>
In-Reply-To: <210078.rc1067743598@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev> <210078.rc1067743598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#discussion_r1068851468
X-GitHub-Login: abathur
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

I like the fix for the CLI tests broadly (and I agree that `resholve = resholveForUtils` sounds like an improvement).
