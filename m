From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 17:28:17 +0000
Message-ID: <176152.rc892670744@nixpkgs.nixlore.dev>
In-Reply-To: <176152.rc892622016@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.rc892622016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892670744
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -170,6 +160,10 @@ if [ "$dontLink" != 1 ]; then
>      export NIX_LINK_TYPE_@suffixSalt@=$linkType
>  fi
>  
> +if [ "$setClangTarget" == 1 ]; then
> +    extraAfter+=(-target $clangTarget)

@Ericson2314 will empty @ variables also be substituted with empty string/nothing or do they get skipped over and left as is?

We still need some way to pass `setClangTarget` from default.nix into cc-wrapper.sh. I can either do something like `export setClangTarget=1` and then instead of of `if [ $setClangTarget...` I can do `if [ @isClang@`. But if unknown @ vars are left as empty then I can do something like:

```
clangTarget=@clanTarget@

...

case $p in
...
-target) clangTarget=$p2
...
esac

...

if [ -n $clangTarget ]; then
    extraAfter+=(-target $clangTarget)
fi
```
