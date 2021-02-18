From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Thu, 18 Feb 2021 02:01:30 +0000
Message-ID: <107784.rc578073553@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r578073553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -136,32 +186,25 @@ let
> [...]
>          dontStrip = true;
>  
> -        # copy-paste openjdk's preFixup
>          preFixup = ''
> +          # We cannot use -exec since wrapProgram is a function but not a
> +          # command.
> +          for bin in $( find "$out" -executable -type f -not -path '*/languages/ruby/lib/gems/*' ); do
> +            if patchelf --print-interpreter "$bin" > /dev/null 2>&1 || head -n 1 "$bin" | grep '^#!' -q; then

```suggestion
            if patchelf --print-interpreter "$bin" &> /dev/null || head -n 1 "$bin" | grep '^#!' -q; then
```
