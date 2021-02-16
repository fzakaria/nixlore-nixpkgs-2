From: "teehemkay" <teehemkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: fix singleton expansion in shell init
Date: Tue, 16 Feb 2021 08:36:57 +0000
Message-ID: <113232.rc576636942@nixpkgs.nixlore.dev>
In-Reply-To: <113232.patch.9c62b9159173@nixpkgs.nixlore.dev>
References: <113232@nixpkgs.nixlore.dev> <113232.patch.9c62b9159173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113232#discussion_r576636942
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

@pacien I may be missing something obvious, but isn't this going to break in the case where `confPath` is not a singleton?
