From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:36:44 +0000
Message-ID: <101127.rc525618038@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc525611077@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc525611077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525618038
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -336,10 +336,16 @@ rec {
> [...]
>      };
>  
> -    shellPackage = package // {
> -      check = x: (package.check x) && (hasAttr "shellPath" x);
> +    packageWithAttr = type: attr: package // {
> +      name = "${type}Package";
> +      description = "${type} package";
> +      check = x: package.check x && hasAttr attr x;

I was thinking about something like:

```
The package you provided as defaults.editor does not have the required attribute `editorCommand`. Please select the correct package or add the passthru to the package as documented in the option.
```

NIx is often already bad enough user experience for new users so it is probably worth being helpful in error messages.
