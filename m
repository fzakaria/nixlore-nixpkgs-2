From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Wed, 15 Feb 2023 15:50:33 +0000
Message-ID: <215330.rc1107306882@nixpkgs.nixlore.dev>
In-Reply-To: <215330.rc1107265837@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.rc1107265837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1107306882
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -578,28 +580,30 @@ self: super: {
> [...]
> -        src = ./markdown-preview-nvim/fix-node-paths.patch;
> -        node = "${nodejs}/bin/node";
> -      })
> -    ];
> -    postInstall = ''
> -      ln -s ${nodeDep}/lib/node_modules/markdown-preview/node_modules $out/app
> -    '';
> +  markdown-preview-nvim = super.markdown-preview-nvim.overrideAttrs (old:

:| They'll likely ask you not to run `nixpkgs-fmt` on the file even though a _lot_ of the code *does* use that formatter and/or style (though I'm sure there's a lot of us that would prefer the whole repo used a single formatter for consistency). You could reset the commit and try `git add -p` and just patch in your lines.
