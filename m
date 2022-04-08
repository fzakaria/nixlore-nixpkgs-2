From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Vim plugins update
Date: Fri, 08 Apr 2022 22:16:30 +0000
Message-ID: <167930.rc846518468@nixpkgs.nixlore.dev>
In-Reply-To: <167930.patch.39614e99084a@nixpkgs.nixlore.dev>
References: <167930@nixpkgs.nixlore.dev> <167930.patch.39614e99084a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167930#discussion_r846518468
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -306,6 +306,10 @@ self: super: {
>      '';
>    };
>  
> +  go-nvim = super.go-nvim.overrideAttrs (old: {
> +    # Makefile that runs tests I wasn't able to get working.
> +    prePatch = "rm Makefile";

I could try harder here, would at least need to bring in a dependency for the tests (plenary) and fixup the path to neovim so it could run.
