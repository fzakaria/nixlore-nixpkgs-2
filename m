From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Improve module conflict error messages
Date: Thu, 09 Feb 2023 07:48:48 +0000
Message-ID: <215455.rc1101084311@nixpkgs.nixlore.dev>
In-Reply-To: <215455.patch.fe734efc9c2c@nixpkgs.nixlore.dev>
References: <215455@nixpkgs.nixlore.dev> <215455.patch.fe734efc9c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215455#discussion_r1101084311
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -184,18 +184,23 @@ rec {
> [...]
>      # Return early if we only have one element
>      # This also makes it work for functions, because the foldl' below would try
>      # to compare the first element with itself, which is false for functions
>      else if length defs == 1 then (head defs).value
>      else (foldl' (first: def:
>        if def.value != first.value then
> -        throw "The option `${showOption loc}' has conflicting definition values:${showDefs [ first def ]}"
> +        throw "The option `${showOption loc}' has conflicting definition values:${showDefs [ first def ]}${suggestion}"

Currently this error looks like:

```
error: The option `fileSystem./home/curtis/VirtualBox VMs.device' has conflicting definition values:
       - In `/etc/nixos/hardware-configuration.nix': "/persist/home/curtis/VirtualBox040VMs"
       - In `/nix/store/[hash]/nixos.nix': "/persist/home/curtis/VirtualBox VMs"
```

Should it have a newline (or two) so that the suggestion isn't on the same line as the last definition?
