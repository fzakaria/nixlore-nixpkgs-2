From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/base: install vim w/nix-syntax plugin
Date: Fri, 02 Dec 2022 15:12:39 +0000
Message-ID: <201380.rc1038241962@nixpkgs.nixlore.dev>
In-Reply-To: <201380.patch.0b5a0cbc69f1@nixpkgs.nixlore.dev>
References: <201380@nixpkgs.nixlore.dev> <201380.patch.0b5a0cbc69f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201380#discussion_r1038241962
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -20,7 +20,13 @@
>      pkgs.mkpasswd # for generating password files
>  
>      # Some text editors.
> -    pkgs.vim
> +    (pkgs.vim_configurable.customize {

```suggestion
    (pkgs.vim.customize {
```

The name `vim_configurable` is absolutely [terrible](https://github.com/NixOS/nixpkgs/pull/145351#issuecomment-1072758490) because it suggests you can't customise the basic `vim`, but you [can](https://github.com/NixOS/nixpkgs/pull/164994/commits/21e45db6f1b196678e967b516a0761922bdf5dd7).

This keeps the ISO size at about 828 MiB on master.
