From: "birlorg" <birlorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Mon, 23 Nov 2020 23:20:24 +0000
Message-ID: <101127.rc529059693@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc525613681@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc525613681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r529059693
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/defaults.nix b/nixos/modules/config/defaults.nix
> @@ -0,0 +1,68 @@
> [...]
> +      description = ''
> +        The package to use as the default editor.
> +
> +        To change the <varname>$EDITOR</varname> variable, set
> +        the editorCommand passthru of the package. For example:
> +
> +        <programlisting>
> +        users.defaults.editor = pkgs.vim // { editorCommand = "gvim -f"; };

maybe something like this:
```
   description = ''
        The package to use as the default editor.

       To change the <varname>$EDITOR</varname> variable, most
       editors will be configured enough that, for example:
 <programlisting>
        users.defaults.editor = pkgs.vim;
</programlisting>
will be enough, but if you want to override what the package provides as editorCommand:

         set the editorCommand passthru of the package. For example:
        <programlisting>
        users.defaults.editor = pkgs.vim // { editorCommand = "gvim -f"; };
       </programlisting>
'';
```
