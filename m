From: "dpetran" <dpetran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb java client native library missing
Date: Mon, 10 Jul 2023 14:57:54 +0000
Message-ID: <242576.c1629142659@nixpkgs.nixlore.dev>
In-Reply-To: <242576@nixpkgs.nixlore.dev>
References: <242576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242576#issuecomment-1629142659
X-GitHub-Login: dpetran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I was able to find the `foundationdb.lib` path by running `nix-shell -p fdb.packages.foundationdb71`, which produced the following output:
```console
$ nix-shell -p fdbPackages.foundationdb71
these 5 paths will be fetched (4.53 MiB download, 27.03 MiB unpacked):
  /nix/store/087609j187svcvxi5rn0jk3b9rh9pm24-file-5.44
  /nix/store/58l0cd5yhzmrnnb03clma75cys8smdqh-foundationdb-7.1.30-dev
  /nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux
  /nix/store/h1i6zdl9x43srgf58b30df86p3w68wm4-foundationdb-7.1.30-lib
  /nix/store/v379zfyn6473hcy2nvlam0vkn120gfbp-gnumake-4.4.1
copying path '/nix/store/087609j187svcvxi5rn0jk3b9rh9pm24-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/h1i6zdl9x43srgf58b30df86p3w68wm4-foundationdb-7.1.30-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/v379zfyn6473hcy2nvlam0vkn120gfbp-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/58l0cd5yhzmrnnb03clma75cys8smdqh-foundationdb-7.1.30-dev' from 'https://cache.nixos.org'...
```
And I saw the lib path at `/nix/store/h1i6zdl9x43srgf58b30df86p3w68wm4-foundationdb-7.1.30-lib`, which I added to the my LD_LIBRARY_PATH:
```console
$ export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/h1i6zdl9x43srgf58b30df86p3w68wm4-foundationdb-7.1.30-lib/lib/
```

And then I ran my basic test again
```
clj -Sdeps '{:deps {org.foundationdb/fdb-java {:mvn/version "7.1.30"}}}' -e '(com.apple.foundationdb.FDB/selectAPIVersion 710)'
```
And it worked! Thank you.

Is manually setting the LD_LIBRARY_PATH in my project the way forward? I didn't see the lib path in the output when I ran the `nixos-rebuild switch` command to run the server, so I'm not sure how to find the lib path without manually inspecting the output of the nix-shell command, and I'd like to avoid that if I can.
