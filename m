From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 20:45:23 +0000
Message-ID: <205636.rc1057907655@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1057894327@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1057894327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057907655
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,163 @@
> [...]
> +        default = "hooks";
> +        example = "protocol://yourserver:port/PREFIX/:hook-id";
> +        description = mdDoc ''
> +          The URL path prefix to use for served hooks.
> +        '';
> +      };
> +      hooks = mkOption {
> +        type = types.str;

> the template syntax would be confined inside JSON strings, so there should no problem translating it to Nix syntax

I guess there are problems with escaping though, e.g.
```
"secret": "{{ getenv "XXXTEST_SECRET" | js }}",
```
isn't valid JSON, so we can't generate that with `pkgs.formats.json`.

It seems like webhook supports passing multiple `-hooks` flags, so we could have one for each hook, and each hook could be either a structured submodule or a literal string.

```nix
hooks.hello = { execute-command = "hello"; };
hooks.helloTemplate = ''{"id": "hello-template", "execute-command": "{{hello "template" | whatever}}"}'';
```
