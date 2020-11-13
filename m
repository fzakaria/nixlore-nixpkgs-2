From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate autocompletion database for awscli2
Date: Fri, 13 Nov 2020 15:46:17 +0000
Message-ID: <101861.rc523034990@nixpkgs.nixlore.dev>
In-Reply-To: <101861.rc521136279@nixpkgs.nixlore.dev>
References: <101861@nixpkgs.nixlore.dev> <101861.rc521136279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101861#discussion_r523034990
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -72,6 +72,8 @@ with py.pkgs; buildPythonApplication rec {
>      mkdir -p $out/share/zsh/site-functions
>      mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
>      rm $out/bin/aws.cmd
> +    # Generate completions
> +    ${src}/scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index

Thanks, good catch. I've pushed an update
