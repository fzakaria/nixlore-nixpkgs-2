From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Sat, 03 Dec 2022 15:04:52 +0000
Message-ID: <195838.rc1038789501@nixpkgs.nixlore.dev>
In-Reply-To: <195838.rc1038067065@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev> <195838.rc1038067065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#discussion_r1038789501
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -15,26 +15,53 @@ let
> [...]
> +      # substitute ${path}
> +      # remove git submodule placeholder
> +      rm -r ${path}
> +      # link submodule
> +      ln -s ${submodule}/ ${path}
> +    ''
> +  ) common.submodules)) + ''
> +    cd cli

I don't think so, but a comment explaining what is going on and why this is needed would be helpful!
