From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Tue, 01 Dec 2020 10:06:33 +0000
Message-ID: <97023.rc533265849@nixpkgs.nixlore.dev>
In-Reply-To: <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r533265849
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -116,6 +129,75 @@ rec {
> [...]
> +              }
> +            '';
> +            default = {};
> +            internal = prefix != [];
> +            type = types.attrsOf (types.submodule {
> +              options.enable = mkOption {
> +                description = ''
> +                  Whether to enable this check.

```suggestion
                  A last resort option to disable a check by setting it to <code>false</code>.
```
