From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exploitdb : missing dependencies
Date: Sun, 16 Oct 2022 06:50:42 +0000
Message-ID: <195956.c1279906082@nixpkgs.nixlore.dev>
In-Reply-To: <195956@nixpkgs.nixlore.dev>
References: <195956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195956#issuecomment-1279906082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@senges, thanks for your report.

It seems to work on NixOS as the requirements are probably available by default or pulled-in by a different package.

```bash
$ searchsploit afd windows local
[i] Found (#1): /nix/store/gnqyj33gj0aipkfj89ckngd6g3056i4j-exploitdb-2022-10-07/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/gnqyj33gj0aipkfj89ckngd6g3056i4j-exploitdb-2022-10-07/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/gnqyj33gj0aipkfj89ckngd6g3056i4j-exploitdb-2022-10-07/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/gnqyj33gj0aipkfj89ckngd6g3056i4j-exploitdb-2022-10-07/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                          |  Path
------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Microsoft Windows (x86) - 'afd.sys' Local Privilege Escalation (MS11-046)                                               | windows_x86/local/40564.c
Microsoft Windows - 'afd.sys' Local Kernel (PoC) (MS11-046)                                                             | windows/dos/18755.c
Microsoft Windows - 'AfdJoinLeaf' Local Privilege Escalation (MS11-080) (Metasploit)                                    | windows/local/21844.rb
Microsoft Windows 7 (x64) - 'afd.sys' Dangling Pointer Privilege Escalation (MS14-040)                                  | windows_x86-64/local/39525.py
Microsoft Windows 7 (x86) - 'afd.sys' Dangling Pointer Privilege Escalation (MS14-040)                                  | windows_x86/local/39446.py
Microsoft Windows XP - 'afd.sys' Local Kernel Denial of Service                                                         | windows/dos/17133.c
Microsoft Windows XP/2003 - 'afd.sys' Local Privilege Escalation (K-plugin) (MS08-066)                                  | windows/local/6757.txt
Microsoft Windows XP/2003 - 'afd.sys' Local Privilege Escalation (MS11-080)                                             | windows/local/18176.py
------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```

Never the less the package should work in different environments as well.
