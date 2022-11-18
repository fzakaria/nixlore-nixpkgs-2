From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Fri, 18 Nov 2022 07:00:25 +0000
Message-ID: <193682.rc1026085973@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975283@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1026085973
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, dotnetCorePackages
> +, marksman
> +, testVersion
> +}:
> +
> +buildDotnetModule rec {
> +  pname = "marksman";
> +  version = "2022-10-30";

I already tried that without luck. I tested it again and my problem was with configure phase. With `dotnetFlags` it works. But it somewhat complicates things, especially with update script.

And what version should I put there? Date without `unstable-` prefix? Upstream builds have a version like `1.0.0-cf1743e`.
