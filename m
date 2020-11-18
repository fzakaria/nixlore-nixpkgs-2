From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:55:16 +0000
Message-ID: <101127.rc525624345@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525624345
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -26,6 +26,22 @@
> [...]
> +     <link linkend="opt-users.defaults.editor">users.defaults.editor</link>, and
> +     <link linkend="opt-users.defaults.pager">users.defaults.pager</link>, respectively.
> +     The <varname>EDITOR</varname> and <varname>PAGER</varname> environment variables can be modified
> +     by changing the <varname>editorCommand</varname> and <varname>pagerCommand</varname> passthru
> +     attributes, respectively. For instance:
> +<programlisting>
> +users.defaults = {
> +  editor = pkgs.vim // { editorCommand = "gvim -f"; };

Please add a note that this example overrides the default `editorCommand` set in vim. That most editors will have a good default configured.

Otherwise I'll bet we'll see `pkgs.vim // {editorCommand = "vim"; };` in use :)
