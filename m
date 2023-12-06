From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 11:58:03 +0000
Message-ID: <243169.rc1417169498@nixpkgs.nixlore.dev>
In-Reply-To: <243169.r1767350722@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.r1767350722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417169498
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +  toplevel = attrsOf section;
> +  section = attrsOf relation;
> +  relation = either (attrsOf value) value;
> +  value = either (listOf atom) atom;
> +  atom = oneOf [int str bool];
> +
> +  formatToplevel = toplevel: concatStringsSep "\n" (mapAttrsToList formatSection toplevel);

While it doesn't necessarily need to be done in this PR, I think it would be a good idea to refactor this to be similar to a format from `pkgs.formats.<name>`, and put it in a separate file. While it's probably too specialized to fit into `pkgs.formats`, it's a good way to package both the generator and the type. This config format is used in `services.kerberos_server` as well.
