From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate autocompletion database for awscli2
Date: Tue, 27 Oct 2020 16:29:36 +0000
Message-ID: <101861.rc512843830@nixpkgs.nixlore.dev>
In-Reply-To: <101861.rc512842134@nixpkgs.nixlore.dev>
References: <101861@nixpkgs.nixlore.dev> <101861.rc512842134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101861#discussion_r512843830
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -72,6 +72,8 @@ with py.pkgs; buildPythonApplication rec {
>      mkdir -p $out/share/zsh/site-functions
>      mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
>      rm $out/bin/aws.cmd
> +    PYTHONPATH=${src}:$PYTHONPATH
> +    ${src}/scripts/gen-ac-index --index-location $out/lib/python3.8/site-packages/awscli/data/ac.index

this is mainly important because if python version changes the build will fail
