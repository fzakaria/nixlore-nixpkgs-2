From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nailgun: split into client and server
Date: Fri, 06 Jan 2023 15:59:54 +0000
Message-ID: <204732.rc1063560733@nixpkgs.nixlore.dev>
In-Reply-To: <204732.rc1063515067@nixpkgs.nixlore.dev>
References: <204732@nixpkgs.nixlore.dev> <204732.rc1063515067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204732#discussion_r1063560733
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nailgun/default.nix b/pkgs/development/tools/nailgun/default.nix
> @@ -8,33 +8,56 @@ let
> [...]
> +      inherit license homepage platforms maintainers;
> +      description = "Client for running Java programs from the command line without incurring the JVM startup overhead";
> +    };
> +  };
> +in
> +symlinkJoin rec {
> +  pname = "nailgun";
> +  inherit client server version;

Backward compatibility? I think wanting to install only one or the other of these is an edge case, and I'm not convinced it'd be worth disrupting the configs of most users of nailgun to achieve this.
