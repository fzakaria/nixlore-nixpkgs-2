From: "sjdwhiting" <sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 09 Apr 2024 18:05:54 +0000
Message-ID: <230623.c2045805070@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2045805070
X-GitHub-Login: sjdwhiting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@V3ntus I was able to take some of what you have here and I've got my own fork here:
https://github.com/sjdwhiting/nixpkgs/blob/master/pkgs/tools/security/wazuh/default.nix

Couple of notes
- I was able to get `install.sh` to run using `fakeroot` but...
- I don't think using `install.sh` as is will work very well. I've tried a few times and I think it will be easier to complile everything and essentially handle it manually. 
- Either way, external dependencies needed to be handled so I took care of that and eliminated the need to run `make deps` which was pretty error prone and I think this is the more `nix` way of doing things. (pretty new to Nix so open to feedback here!)
- I've been slowly applying script patches to handle issues with commands being unavailable or failing to run. 

The biggest issue I'm running into now is various times when `make` or other scripts that get called in the process want to manipulate files and it is blocked from doing so. Here is the latest example 

```make[2]: Leaving directory '/nix/store/xb5hbjld2gpi1jf3f06mwpw85klbdagq-wazuh-agent-4.7.3/src/external/libarchive'
make[1]: Leaving directory '/nix/store/xb5hbjld2gpi1jf3f06mwpw85klbdagq-wazuh-agent-4.7.3/src/external/libarchive'
cp /nix/store/a3zlvnswi1p8cg7i9w4lpnvaankc7dxx-gcc-12.3.0-lib/lib/libstdc++.so.6 libstdc++.so.6
strip -x libstdc++.so.6
/nix/store/3z013mdl9cvpgvavpj19rbilihz4clvi-binutils-2.40/bin/strip: unable to copy file 'libstdc++.so.6'; reason: Permission denied
make: *** [Makefile:775: libstdc++.so.6] Error 1
error: builder for '/nix/store/ydqi49bbi2hmsnd5zhr25xfvjqah0an4-wazuh-agent-4.7.3.drv' failed with exit code 2;
       last 10 log lines:
       >   CCLD     bsdcpio
       >   CC       cat/bsdcat-bsdcat.o
       >   CC       cat/bsdcat-cmdline.o
       >   CCLD     bsdcat
       > make[2]: Leaving directory '/nix/store/xb5hbjld2gpi1jf3f06mwpw85klbdagq-wazuh-agent-4.7.3/src/external/libarchive'
       > make[1]: Leaving directory '/nix/store/xb5hbjld2gpi1jf3f06mwpw85klbdagq-wazuh-agent-4.7.3/src/external/libarchive'
       > cp /nix/store/a3zlvnswi1p8cg7i9w4lpnvaankc7dxx-gcc-12.3.0-lib/lib/libstdc++.so.6 libstdc++.so.6
       > strip -x libstdc++.so.6
       > /nix/store/3z013mdl9cvpgvavpj19rbilihz4clvi-binutils-2.40/bin/strip: unable to copy file 'libstdc++.so.6'; reason: Permission denied
       > make: *** [Makefile:775: libstdc++.so.6] Error 1
       For full logs, run 'nix-store -l /nix/store/ydqi49bbi2hmsnd5zhr25xfvjqah0an4-wazuh-agent-4.7.3.drv'.```
