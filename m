From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Small option type adjustments
Date: Sun, 30 May 2021 12:33:49 +0000
Message-ID: <124404.rc642070025@nixpkgs.nixlore.dev>
In-Reply-To: <124404.rc639022134@nixpkgs.nixlore.dev>
References: <124404@nixpkgs.nixlore.dev> <124404.rc639022134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124404#discussion_r642070025
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -119,7 +119,7 @@ in
>        };
>  
>        dataDir = mkOption {
> -        type        = types.str;
> +        type        = types.path;

Thank you for your explanation. However, I still get the feeling we are talking
about two different things here.

I know that passing `./.` will result in nix storing this directory in the
store, but, if my understanding of nix serves me correctly, this happens in a
phase before this type checking is actually applied. The typechecker looking at
this declaration would then see a string `"/nix/store/..."`.

What my suggested change in this case would do is prevent people from
accidentally typing `var/lib/terraria`. Granted, this is probably rather rare,
but a more interesting case would be that potential editors of nixos options
know that they can suggest an (existing) path for this option via a filepicker
for example.

There are other options like this already:

`nixos/modules/services/misc/gitweb.nix`:

```nix
projectroot = mkOption {
  default = "/srv/git";
  type = types.path;
  description = ''
    Path to git projects (bare repositories) that should be served by
    gitweb. Must not end with a slash.
  '';
};
```

or

`nixos/modules/services/networking/aria2.nix`:

```nix
downloadDir = mkOption {
  type = types.path;
  default = downloadDir;
  description = ''
      Directory to store downloaded files.
  '';
};
```

Clearly these cannot be copied to the store.

I am not too invested in this, so I will remove it, but one day I would like to
understand this topic a bit better.
