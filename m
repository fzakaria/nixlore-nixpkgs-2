From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Tue, 24 Jan 2023 01:55:27 +0000
Message-ID: <195838.rc1084753210@nixpkgs.nixlore.dev>
In-Reply-To: <195838.rc1038067065@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev> <195838.rc1038067065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#discussion_r1084753210
X-GitHub-Login: Et7f3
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

Does `fetchSubmodules = true` is a viable option ?
https://github.com/NixOS/nixpkgs/blob/master/doc/builders/fetchers.chapter.md#fetchgit-fetchgit
