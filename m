From: "hcur" <hcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 16:14:59 +0000
Message-ID: <181300.c1185693569@nixpkgs.nixlore.dev>
In-Reply-To: <181300@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#issuecomment-1185693569
X-GitHub-Login: hcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to update the sha when I changed the rev, haha

Updated the commits based on those changes, but now install doesn't work for me locally; it errors out with:

       > installing
       > install flags: SHELL=/nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16/bin/bash PREFIX=\$\(out\) install
       > install -m644 warpd.1.gz /nix/store/js9s9sw7g0irhzn4i1a02gpglg29jxzy-warpd-1.3.2/share/man/man1/
       > install: cannot create regular file '/nix/store/js9s9sw7g0irhzn4i1a02gpglg29jxzy-warpd-1.3.2/share/man/man1/': No such file or directory
       > make: *** [Makefile:63: install] Error 1
       For full logs, run 'nix log /nix/store/hwrbbdn26bsrfpydbp6p2vslfmkjfdpc-warpd-1.3.2.drv'.

(This is installing through `nix-env -f ~/s/nixpkgs -iA warpd`)

Adding this allows it to install without a problem:

    preConfigure = ''
      mkdir -p $out/share/man/man1
      mkdir -p $out/bin # adding just the above caused it to throw an error about this dir too
    '';

Which seems odd, since you had mentioned in an earlier suggestion that Nix should do this automatically during the install phase. This bit of code isn't included in the most recent commits for that reason but I should note that at this PR's current state I couldn't get the package to build.
