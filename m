From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/documentation: avoid copying nixpkgs subpaths"
Date: Wed, 05 Jan 2022 12:03:28 +0000
Message-ID: <153592.c1005627043@nixpkgs.nixlore.dev>
In-Reply-To: <153592@nixpkgs.nixlore.dev>
References: <153592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153592#issuecomment-1005627043
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we've just retested with nix 2.4, 2.5.1, and 2.6.0pre20211217_6e6e998. all of them fail with the same error:
```
error: 'builtins.storePath' is not allowed in pure evaluation mode

       at /nix/store/zzh8c75c5bvivyh5lpfivmd472spx0vb-source/nixos/modules/misc/documentation.nix:72:19:

           71|           if isStorePath pkgs.path
           72|           then "${builtins.storePath pkgs.path}/${dir}"
             |                   ^
           73|           else filter "${toString pkgs.path}/${dir}";
```
very strange :(
