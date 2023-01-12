From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Treat any build/target host as non-local
Date: Thu, 12 Jan 2023 16:21:47 +0000
Message-ID: <148921.c1380667128@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921#issuecomment-1380667128
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to the confusion, I'd like to report another problem with this commit. Perhaps I'm doing it wrong, in that case please let me know!
Anyway, reverting this specific commit fixes both issues below for me.

I'm using `nixos-rebuild switch --target-host <host> --use-remote-sudo --use-substitutes --flake .#<host>` to update one of my VMs.
This commit caused the output of `sudo` hidden. I can get past that by monitoring the process list and typing the password when ps shows that sudo is waiting for it.

But then, after the 2nd sudo prompt (which does get displayed!), I get the following errors, and the remote system fails to switch accordingly:
```
error: selector 'password' matches no derivations, maybe you meant:
       password-store
bash: line 2: these: command not found
: No such file or directoryfqli5g4y2s6av7v3x3sb91lqs3vxih-nixos-help.drv
: No such file or directory88mxnzbbim23ddm5wb3sx57r8v2a64-nixos-help.drv
: No such file or directoryf03qklngdx9smqnfh3k81r8yrlm62l-builder.pl.drv
: No such file or directory33ifym20yzlgp4p4glgdf1kim3p01q-nixos-enter.drv
: No such file or directorygsaal7n6ij8hf8p6d43b02i3i140fd-nixos-rebuild.drv
<snip a lot of these type of lines>
bash: -c: line 101: syntax error near unexpected token `('
'ash: -c: line 101: `these 138 paths will be fetched (230.42 MiB download, 797.24 MiB unpacked):
Shared connection to xxx.xxx.xxx.xxx closed.
$
```
