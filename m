From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.packdir: only include python3 if needed
Date: Fri, 02 Dec 2022 16:13:01 +0000
Message-ID: <204128.rc1038301826@nixpkgs.nixlore.dev>
In-Reply-To: <204128.patch.cda13fae0370@nixpkgs.nixlore.dev>
References: <204128@nixpkgs.nixlore.dev> <204128.patch.cda13fae0370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204128#discussion_r1038301826
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -201,7 +201,7 @@ let
>          ln -s ${python3Env}/${python3Env.sitePackages} $out/pack/${packageName}/start/__python3_dependencies/python3
>        '';
>      in
> -      [ packdirStart packdirOpt python3link ];
> +      [ packdirStart packdirOpt ] ++ lib.optional (allPython3Dependencies {} != []) python3link;

This passes `{}` as `ps`, which may break evaluation if someone writes
`python3Dependencies = ps: lib.optionals (ps.somepkg.somecondition) [ ps.someotherpkg ];`
We doesn't have this pattern in nixpkgs currently. But just to remind.
