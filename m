From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.32-39 -> 2.32-40
Date: Tue, 30 Mar 2021 13:43:38 +0000
Message-ID: <117858.rc604109013@nixpkgs.nixlore.dev>
In-Reply-To: <117858.patch.6fb325e38947@nixpkgs.nixlore.dev>
References: <117858@nixpkgs.nixlore.dev> <117858.patch.6fb325e38947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117858#discussion_r604109013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -63,8 +63,8 @@ stdenv.mkDerivation ({
>           and using git or something would complicate bootstrapping.
>           Fortunately it's not too big.
>            $ git checkout origin/release/2.32/master; git describe
> -          glibc-2.32-39-g44b3959329
> -          $ git show --reverse glibc-2.32.. | gzip -n -9 --rsyncable - > 2.32-master.patch.gz
> +          glibc-2.32-40-g778b8d3786
> +          $ git show --minimal --reverse glibc-2.32.. | gzip -n -9 --rsyncable - > 2.32-master.patch.gz

```suggestion
          $ git show --minimal --reverse glibc-2.32.. | gzip -n -9 --rsyncable - > 2.32-master.patch.gz
          
          To compare the archive contents zdiff can be used.
          $ zdiff -u $file $file2
```

maybe a good information for reviewers.
