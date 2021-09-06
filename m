From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 4.8.1 -> 4.9.0
Date: Mon, 06 Sep 2021 14:22:20 +0000
Message-ID: <136746.r747268159@nixpkgs.nixlore.dev>
In-Reply-To: <136746@nixpkgs.nixlore.dev>
References: <136746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136746#pullrequestreview-747268159
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good
> new features:
> - new registered commands:
>   - "show_entry" enters the directory of the given name and highlights the base name.
>   - "vdir_add_entry" adds an full path name to an existing virtual dir or creates a new virtual dir with that entry.
>   - "vdir_from_script_stack" creates a new virtual dir with all elements of a selected ScriptOp stack.
> - registered commands with arguments can now also be selected in ScriptOp and from command menu. In ScriptOp, the arguments can be given directly or via dynamic flag replacement. In command menu, a dialog appears asking for the argument, which can also be entered directly or via flag replacement.
> - the chmod command can now be configured to directly apply a given set of permissions without asking. The octal representation of the chosen permission is shown as well and can be entered directly too.
>
> improvements:
>
> - support config directory according to freedesktop specification in $HOME/.config/worker instead of $HOME/.worker. The latter directory still takes precedence over the former if it exists so no changes must be made and it only applies to new installations.
>
> fixes:
>
> - fixed problems with temporary files:
>   - if /tmp (or $TMPDIR) is mounted noexec, command execution in a terminal did not work. The configuration value for the terminal to use must be changed to make it work. The default value is changed accordingly.
>   - if $TMPDIR contains spaces or other special characters, command execution did not work correctly. Due to missing quoting, files that are part of the TMPDIR string might be unintentionally overwritten.
> - fixed bug in Polish translation which changed language back to English on save.

http://www.boomerangsworld.de/cms/worker/changes.html#org3ff016c

Successfully builds (took me 7 minutes), basic functionality works for me (i.e. able to list files on my laptop), CJK characters cannot be displayed with this app, but I think this is expected so looks good to me so far.

https://user-images.githubusercontent.com/20080233/132231175-ff785319-3911-4558-8990-a592db62c12d.png

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
