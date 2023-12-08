From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 18:02:15 +0000
Message-ID: <243169.rc1420854631@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1420854631
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +        default = { };
> +        type = format.type;
> +        description = mdDoc ''
> +          Structured contents of the {file}`krb5.conf` file. See
> +          {manpage}`krb5.conf(5)` for details about configuration.
> +        '';
> +        example = {
> +          module = [ "" ];

I've not yet found any examples of config files that include modules, and I believe the usecase is rare. The people who are going to be using this, will probably actively seek it out anyway, so I don't think it's necessary to include in the example when we have no good example. Especially considering the option will appear in the manual/search.nixos.org (probably, I haven't verified)

In fact, I think this is rather a good example of how to break the generator. I suspect this would create a line that contains `module `, which AFAIK is not valid config. Let's add an assert for empty strings or silently filter them out in the generator maybe?
