From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Fri, 21 May 2021 22:56:59 +0000
Message-ID: <123930.rc637286022@nixpkgs.nixlore.dev>
In-Reply-To: <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637286022
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -51,18 +49,16 @@
> [...]
> +  version = "6.7";
>  
>    # don't fetch releases from the GitHub mirror, they are broken
>    src = fetchgit {
>      url = "git://git.ardour.org/ardour/ardour.git";
>      rev = version;
> -    sha256 = "0sd38hchyr16biq9hcxha4ljy3pf0yhcgn90i5zfqcznnc57ildx";
> +    sha256 = "1rjc29fjwgvqbg3gnmy50mrz8mh5x4nwddglasvwx83nc87qwllx";

When trying `nix-build -A ardour` in the root, I'm getting:

```
hash mismatch in fixed-output derivation '/nix/store/cwr8cahqf89z114d958q8sii2ynqdxrs-ardour':                                                        
  wanted: sha256:1rjc29fjwgvqbg3gnmy50mrz8mh5x4nwddglasvwx83nc87qwllx                                                                                          
  got:    sha256:19jc29fjwgvqbg3gnmy50mrz8mh5x4nwddglasvwx83nc87qwllx
```
