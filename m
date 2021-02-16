From: "teehemkay" <teehemkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: fix singleton expansion in shell init
Date: Tue, 16 Feb 2021 10:12:05 +0000
Message-ID: <113232.rc576702896@nixpkgs.nixlore.dev>
In-Reply-To: <113232.rc576636942@nixpkgs.nixlore.dev>
References: <113232@nixpkgs.nixlore.dev> <113232.rc576636942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113232#discussion_r576702896
X-GitHub-Login: teehemkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -14,12 +14,12 @@ let
> [...]
>  
>  in writeShellScriptBin "fish" ''
>    ${fish}/bin/fish --init-command "
>      set --prepend fish_complete_path ${escapeShellArgs complPath}
>      set --prepend fish_function_path ${escapeShellArgs funcPath}
> -    for c in {${concatStringsSep "," safeConfPath}}/*; source $c; end
> +    set --local fish_conf_source_path ${escapeShellArgs confPath}
> +    for c in $fish_conf_source_path/*; source $c; end

Please ignore my previous comment and thank you for helping me better understand fish cartesian products.
