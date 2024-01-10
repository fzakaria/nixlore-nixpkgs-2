From: "rvem" <rvem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] youtrack: 2022.3.65371 -> 2023.3.23390
Date: Wed, 10 Jan 2024 14:25:15 +0000
Message-ID: <254214.rc1447457378@nixpkgs.nixlore.dev>
In-Reply-To: <254214.patch.7bb28aac245e@nixpkgs.nixlore.dev>
References: <254214@nixpkgs.nixlore.dev> <254214.patch.7bb28aac245e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254214#discussion_r1447457378
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
> @@ -1,131 +1,178 @@
> [...]
> +      description = lib.mdDoc ''
> +        Settings directly set in a YouTrack configuration file.
> +        See https://www.jetbrains.com/help/youtrack/server/2023.1/YouTrack-Java-Start-Parameters.html
> +        for more information.
> +      '';
> +      example = {
> +        tls-redirect-from-http = true;
> +        jetbrains.youtrack.admin.restore = true;

Looks like options from [general parameter](https://www.jetbrains.com/help/youtrack/server/2023.1/YouTrack-Java-Start-Parameters.html#general-parameters) need to be specified as JVM options, i.e. something like `youtrack configure -J-Djetbrains.youtrack.admin.restore=true`, so this particular example doesn't look correct.
Specifying [environment parameters](https://www.jetbrains.com/help/youtrack/server/2023.1/YouTrack-Java-Start-Parameters.html#environmental-parameters) works just fine :relieved:
