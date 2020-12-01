From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Tue, 01 Dec 2020 10:27:04 +0000
Message-ID: <97023.rc533290348@nixpkgs.nixlore.dev>
In-Reply-To: <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r533290348
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -116,6 +129,75 @@ rec {
> [...]
> +                  The message to display if this check triggers.
> +                  To display option names in the message, add
> +                  <literal>options</literal> to the module function arguments
> +                  and use <literal>''${options.path.to.option}</literal>.
> +                '';
> +                type = types.str;
> +                example = literalExample ''
> +                  Enabling both ''${options.services.foo.enable} and ''${options.services.bar.enable} is not possible.

This will render as function application.
```nix
Enabling both ${options.services.foo.enable} and ${options.services.bar.enable} is not possible.
```
instead of a string literal
```nix
"Enabling both ${options.services.foo.enable} and ${options.services.bar.enable} is not possible."
```

Perhaps `literalExample` should have been called `verbatimExample`.
