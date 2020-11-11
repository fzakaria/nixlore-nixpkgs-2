From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate autocompletion database for awscli2
Date: Wed, 11 Nov 2020 06:20:11 +0000
Message-ID: <101861.rc521136279@nixpkgs.nixlore.dev>
In-Reply-To: <101861.patch.e2efc8974d98@nixpkgs.nixlore.dev>
References: <101861@nixpkgs.nixlore.dev> <101861.patch.e2efc8974d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101861#discussion_r521136279
X-GitHub-Login: dbirks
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

```suggestion
    # Generate completions
    patchShebangs scripts/gen-ac-index
    ./scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index
```

Patching the shebang in the gen-ac-index script, after getting this error:
```
/nix/store/8qagiljbmjs1m6ndchl7b2h9b2vvcx7x-stdenv-linux/setup: /nix/store/1vna73hv36dkbw64l21r0a2hsq8gfxj1-source/scripts/gen-ac-index: /usr/bin/env: bad interpreter: No such file or directory
```

And then replaced `${src}/` with just `./` after getting this error:
```
sed: couldn't open temporary file
```
A little bit of googling made me think that $src is read-only, so the shebang wouldn't be patched. I haven't confirmed that yet, but using just `./` worked for me.
