From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exploitdb : missing dependencies
Date: Tue, 31 Jan 2023 02:59:03 +0000
Message-ID: <195956.c1409669629@nixpkgs.nixlore.dev>
In-Reply-To: <195956@nixpkgs.nixlore.dev>
References: <195956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195956#issuecomment-1409669629
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@applePrincess @fabaff I decided to see if resholve could be of any help here (but had mixed luck). It's not very elegant, but I did get it into a working state:

```console
$ env PATH= result/bin/searchsploit afd windows local
/nix/store/5rh915pdv449v59vdzij9i54fa7d1hzw-exploitdb-2022-11-22/share/exploitdb/searchsploit: line 696: dirname: No such file or directory
/nix/store/5rh915pdv449v59vdzij9i54fa7d1hzw-exploitdb-2022-11-22/share/exploitdb/searchsploit: line 699: readlink: No such file or directory
/nix/store/5rh915pdv449v59vdzij9i54fa7d1hzw-exploitdb-2022-11-22/share/exploitdb/searchsploit: line 699: dirname: No such file or directory
[!] Could not find: rc_file ~ 

$ env PATH= result-resholved/bin/searchsploit afd windows local
[i] Found (#1): /nix/store/kb4kwf0r3sadmg20bavwlh3i3z1a3szq-exploitdb-2022-11-22/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/kb4kwf0r3sadmg20bavwlh3i3z1a3szq-exploitdb-2022-11-22/share/exploitdb/.searchsploit_rc" which has "package_array: exploitdb" to point too: path_array+=("/nix/store/kb4kwf0r3sadmg20bavwlh3i3z1a3szq-exploitdb-2022-11-22/share/exploitdb")

[i] Found (#1): /nix/store/kb4kwf0r3sadmg20bavwlh3i3z1a3szq-exploitdb-2022-11-22/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/kb4kwf0r3sadmg20bavwlh3i3z1a3szq-exploitdb-2022-11-22/share/exploitdb/.searchsploit_rc" which has "package_array: exploitdb" to point too: path_array+=("/nix/store/kb4kwf0r3sadmg20bavwlh3i3z1a3szq-exploitdb-2022-11-22/share/exploitdb")

---------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                |  Path
---------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Flash ActiveX 28.0.0.137 - Code Execution (1)                                                                                                 | windows/local/44744.txt
Flash ActiveX 28.0.0.137 - Code Execution (2)                                                                                                 | windows/local/44745.txt
Microsoft Windows (x86) - 'afd.sys' Local Privilege Escalation (MS11-046)                                                                     | windows_x86/local/40564.c
Microsoft Windows - 'afd.sys' Local Kernel (PoC) (MS11-046)                                                                                   | windows/dos/18755.c
Microsoft Windows - 'AfdJoinLeaf' Local Privilege Escalation (MS11-080) (Metasploit)                                                          | windows/local/21844.rb
Microsoft Windows 7 (x64) - 'afd.sys' Dangling Pointer Privilege Escalation (MS14-040)                                                        | windows_x86-64/local/39525.py
Microsoft Windows 7 (x86) - 'afd.sys' Dangling Pointer Privilege Escalation (MS14-040)                                                        | windows_x86/local/39446.py
Microsoft Windows XP - 'afd.sys' Local Kernel Denial of Service                                                                               | windows/dos/17133.c
Microsoft Windows XP/2003 - 'afd.sys' Local Privilege Escalation (K-plugin) (MS08-066)                                                        | windows/local/6757.txt
Microsoft Windows XP/2003 - 'afd.sys' Local Privilege Escalation (MS11-080)                                                                   | windows/local/18176.py
---------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

It did manage to shake [a bunch of additional dependencies](https://github.com/NixOS/nixpkgs/compare/master...abathur:nixpkgs:resholve_exploitdb#diff-c16940937411cf40b467ab939bcc30aec8e3a48bddee4db8a0e1ee543d9e0a87R56-R72) out, but there are also a few problems that make me think it's simpler to just use a wrapper to append deps to PATH. (There's some very-dynamic string eval behavior around how it builds and runs the various `*SEARCH` variables that either requires hand-patching or injecting/wrapping a PATH. It also has invocations of `apt`, `apt-cache` and so-on.)

I pushed this attempt up at https://github.com/NixOS/nixpkgs/compare/master...abathur:nixpkgs:resholve_exploitdb#diff-c16940937411cf40b467ab939bcc30aec8e3a48bddee4db8a0e1ee543d9e0a87R56-R72 in case it has any value as reference.
