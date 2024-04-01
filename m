From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Metasploit: msfvenom - Error: unloadable payload
Date: Mon, 01 Apr 2024 14:17:59 +0000
Message-ID: <256419.c2029830232@nixpkgs.nixlore.dev>
In-Reply-To: <256419@nixpkgs.nixlore.dev>
References: <256419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256419#issuecomment-2029830232
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hitting the "unloadable payload" issue as shown above today. When I run msfvenom from nixpkgs/23.11 it seems to work, but the nixpkgs/unstable version doesnt seem to know it has any payloads.
```
$ /nix/store/19q437c7l6qizf47160n3f6qzqfaszwl-metasploit-framework-6.4.0/bin/msfvenom --list payloads

Framework Payloads (948 total) [--payload <value>]
==================================================

    Name  Description
    ----  -----------

$ /nix/store/gydh2k1xnqvrxpgxd6ziirx9gv91i2s0-metasploit-framework-6.3.43/bin/msfvenom --list payloads

Framework Payloads (948 total) [--payload <value>]
==================================================

    Name                                                               Description
    ----                                                               -----------
    aix/ppc/shell_bind_tcp                                             Listen for a connection and spawn a command shell
    aix/ppc/shell_find_port                                            Spawn a shell on an established connection
    aix/ppc/shell_interact                                             Simply execve /bin/sh (for inetd programs)
    aix/ppc/shell_reverse_tcp                                          Connect back to attacker and spawn a command shell
    [.......]
```
(unstable first, no payloads listed. 23.11 second, lots of payloads)
