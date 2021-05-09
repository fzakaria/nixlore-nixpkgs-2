From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: fix paths to systemd tools in vpnc-script
Date: Sun, 09 May 2021 18:59:45 +0000
Message-ID: <121917.c835864216@nixpkgs.nixlore.dev>
In-Reply-To: <121917@nixpkgs.nixlore.dev>
References: <121917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121917#issuecomment-835864216
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to use resholve but this is as far as I got.
>
> ```
> $ resholve --interpreter `which bash` --path /run/current-system/bin --keep '.:/etc/functions.sh;$script' --keep '$IPROUTE' vpnc-script
> Traceback (most recent call last):
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1990, in <module>
>     sys.exit(punshow())
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 622, in punshow
>     epilogue=args.epilogue,
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 486, in resolve_script
>     script_path, shebang=shebang, prologue=prologue, epilogue=epilogue
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1401, in __init__
>     self.Visit(node)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1965, in Visit
>     self.VisitChildren(node)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1980, in VisitChildren
>     self.Visit(item)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1965, in Visit
>     self.VisitChildren(node)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1984, in VisitChildren
>     self.Visit(child)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1965, in Visit
>     self.VisitChildren(node)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1980, in VisitChildren
>     self.Visit(item)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1964, in Visit
>     self._Visit(node)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1958, in _Visit
>     self._visit_command_Simple(node)
>   File "/nix/store/7m6r5wzmpc3fs148prq9dimqi7w64h12-resholve-0.5.1/bin/.resholve-wrapped", line 1668, in _visit_command_Simple
>     node,
> Exception: ('Trying to handle exec but it lacks a required argument', (command.Simple
>   words: [(compound_word parts:[(Token id:Id.Lit_Chars span_id:4287 val:exec)])]
>   redirects: [
>     (redir
>       op: (Token id:Id.Redir_Less span_id:4289 val:'6<')
>       loc: (redir_loc.Fd fd:6)
>       arg: 
>         (compound_word
>           parts: [
>             (double_quoted
>               left: (Token id:Id.Left_DoubleQuote span_id:4291 val:'"')
>               parts: [
>                 (simple_var_sub
>                   token: (Token id:Id.VSub_DollarName span_id:4292 val:'$RESOLV_CONF_BACKUP')
>                 )
>               ]
>               multiline: F
>               spids: [4291 4293]
>             )
>           ]
>         )
>     )
>   ]
>   do_fork: T
> ))
> ```
>
> Does the command look right? Seems to me like the keep directive `$script` shouldn’t be needed since it’s a local variable in a `for` loop.

hum I don't know, cc @abathur maybe?
