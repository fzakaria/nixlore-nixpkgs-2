From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate autocompletion database for awscli2
Date: Tue, 27 Oct 2020 17:32:35 +0000
Message-ID: <101861.rc512890567@nixpkgs.nixlore.dev>
In-Reply-To: <101861.rc512841909@nixpkgs.nixlore.dev>
References: <101861@nixpkgs.nixlore.dev> <101861.rc512841909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101861#discussion_r512890567
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -72,6 +72,8 @@ with py.pkgs; buildPythonApplication rec {
>      mkdir -p $out/share/zsh/site-functions
>      mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
>      rm $out/bin/aws.cmd
> +    PYTHONPATH=${src}:$PYTHONPATH

Hm. Actually I'm not sure this line is necessary at all.

My original hacky local tests for this looked something like:
```nix
  awscli2 = pkgs.awscli2.overrideAttrs(oldAttrs: rec {
    postBuild = ''
      PYTHONPATH=${oldAttrs.src}:$PYTHONPATH
      ${oldAttrs.src}/scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index
    '';
  });
```

but I couldn't get scripts/gen-ac-index to import from `/nix/store/1vna73hv36dkbw64l21r0a2hsq8gfxj1-source/awscli/autocomplete/local` without the `PYTHONPATH` line.

For some reason, though, it's not necessary in this PR - I'm not entirely sure why.
