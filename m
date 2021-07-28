From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit: support cross-compilation
Date: Wed, 28 Jul 2021 13:51:32 +0000
Message-ID: <131705.c888326293@nixpkgs.nixlore.dev>
In-Reply-To: <131705@nixpkgs.nixlore.dev>
References: <131705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131705#issuecomment-888326293
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this broke the cgit package, because the cgit.cgi script is no longer installed in `$out`. (I bisected it with `nix-build -A cgit && test -f ./result/cgit/cgit.cgi`).

Looking at the build log, it seems the new way of setting CGIT_SCRIPT_PATH does not work:

```
installing                                                                                                                                                                                                         
install flags: SHELL=/nix/store/b45zavallnsvqwjs9wg9xw167jcs0935-bash-4.4-p23/bin/bash prefix=\$\(out\) CGIT_SCRIPT_PATH=\$out/cgit/ CC=cc AR=ar install                                                           
    SUBDIR git                                                                                                                                                                                                     
install -m 0755 -d ut/cgit/                                                                                                                                                                                        
install -m 0755 cgit ut/cgit//cgit.cgi                                                                                                                                                                             
install -m 0755 -d ut/cgit/                                                                                                                                                                                        
install -m 0644 cgit.css ut/cgit//cgit.css                                                                                                                                                                         
install -m 0644 cgit.png ut/cgit//cgit.png                                                                                                                                                                         
install -m 0644 favicon.ico ut/cgit//favicon.ico                                                                                                                                                                   
install -m 0644 robots.txt ut/cgit//robots.txt 
```
