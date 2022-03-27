From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Sun, 27 Mar 2022 12:38:22 +0000
Message-ID: <165472.rc835901415@nixpkgs.nixlore.dev>
In-Reply-To: <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev> <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#discussion_r835901415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -0,0 +1,156 @@
> [...]
> +      "-DTITLE_BAR_FORMAT_IDLE=yuzu ${branch} ${version}"
> +      "-DTITLE_BAR_FORMAT_RUNNING=yuzu ${branch} ${version} | {3}"
> +    )
> +  '';
> +
> +  # This must be done after cmake finishes as it overwrites the file
> +  postConfigure = ''
> +    cp ${compat-list} ./dist/compatibility_list/compatibility_list.json

Could we symlink it?
