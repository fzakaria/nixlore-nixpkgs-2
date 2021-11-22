From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:14:43 +0000
Message-ID: <146515.rc754674691@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754674691
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/sources.chapter.xml b/nixos/doc/manual/from_md/development/sources.chapter.xml
> @@ -72,19 +72,21 @@ $ git merge origin/nixos-17.03
> [...]
> -    default by adding a symlink in <literal>~/.nix-defexpr</literal>:
> +    default by adding a symlink in
> +    <literal>$XDG_DATA_HOME/nix/defexpr</literal> (or the legacy
> +    <literal>~/.nix-defexpr</literal>):
>    </para>
>    <programlisting>
> -$ ln -s /my/sources/nixpkgs ~/.nix-defexpr/nixpkgs
> +$ ln -s /my/sources/nixpkgs &quot;$XDG_DATA_HOME/nix/defexpr&quot;

```suggestion
$ ln -s /my/sources/nixpkgs &quot;$XDG_STATE_HOME/nix/defexpr&quot;
```
