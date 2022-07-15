From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Fri, 15 Jul 2022 03:15:07 +0000
Message-ID: <179772.rc921776248@nixpkgs.nixlore.dev>
In-Reply-To: <179772.rc920029767@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.rc920029767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r921776248
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +      type = types.attrsOf types.anything;
> +      default = {};
> +      example = "self.sourceInfo";
> +      description = ''
> +        The source information of a flake-based NixOS configuration.
> +        If set, the attribute <literal>configurationRevision</literal>
> +        will appear properly in the output of
> +        <literal>nixos-version --json</literal>.

It does not. Currently, the menus contain [only the `shortRev` of `nixpkgs`](https://github.com/NixOS/nixpkgs/blob/0b683abff06fe55755ea992ba47f2e787081a30f/flake.nix#L26). Should we add the configuration revision to `versionSuffix` too? If both revisions are to be included, they should be made distinctive.

Note that the `nixpkgs` revision can be `dirty` too; we may develop a uniform way to obtain revisions, and apply it to both occasions. What do you think about my earlier proposals on setting the `dirty` tag? I can start to work on a prototype after we discuss and reach an agreement.
