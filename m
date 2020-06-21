From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Sun, 21 Jun 2020 07:35:01 +0000
Message-ID: <91046.rc443191423@nixpkgs.nixlore.dev>
In-Reply-To: <91046.rc443020339@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev> <91046.rc443020339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#discussion_r443191423
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
> @@ -38,7 +38,11 @@ starting VDE switch for network 1
> [...]
> -  The machine state is kept across VM restarts in
> -  <filename>/tmp/vm-state-</filename><varname>machinename</varname>.
> +  You can keep the VMs states by using the <command>--keep-vm-state</command> flag.
> +<screen>
> +<prompt>$ </prompt>./result/bin/nixos-run-vms --keep-vm-state
> +</screen>
> +  The machine state will then be stored in the
> +  <filename>/tmp/vm-state-</filename><varname>machinename</varname> directory.

:+1:

For the record, this part was already there, I did not edit it.

Also:
```
~/Code/nixpkgs/nixos/doc(nin-delete-vm-state*) » ag "\/tmp"                                                                                                                                                                   
manual/release-notes/rl-1412.xml
406:     run <command>rm -rf /tmp/.vbox*</command>. The line <literal>imports = [
manual/release-notes/rl-1909.xml
228:     directory instead of <filename class="directory">/tmp</filename>. So
manual/release-notes/rl-2009.xml
102:        - allow MySQL to read from /home and /tmp directories when using <literal>LOAD DATA INFILE</literal>
manual/release-notes/rl-2003.xml
504:      If you rely on <literal>/tmp</literal> being shared with other services, explicitly override this by
manual/development/running-nixos-tests-interactively.xml
21:<prompt>&gt;</prompt> machine.succeed("touch /tmp/foo")
46:  <filename>/tmp/vm-state-</filename><varname>machinename</varname> directory.
manual/development/building-parts.xml
108:    /run/systemd/system/tmp-httpd.service

~/Code/nixpkgs/nixos/doc(nin-delete-vm-state*) » ag "\$TMPDIR"
< 0 match>                                                                                                                                                     
```
You might want to edit this tree-wide. (in another PR)
