From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Mon, 10 Jul 2023 21:48:53 +0000
Message-ID: <179713.c1629777238@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1629777238
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can successfully build the derivation with `nix-build -A openocd-rp2040`, but `nixpkgs-review rev head` fails...

```
error: builder for '/nix/store/yfk100p5q966a60yyrjdc9yh8jjasv7k-openocd-8e3c38f.drv' failed with exit code 128;
       last 10 log lines:
       > Submodule 'jimtcl' (https://github.com/msteveb/jimtcl.git) registered for path 'jimtcl'
       > Submodule 'src/jtag/drivers/libjaylink' (https://gitlab.zapb.de/libjaylink/libjaylink.git) registered for path 'src/jtag/drivers/libjaylink'
       > Submodule 'tools/git2cl' (https://git.savannah.nongnu.org/git/git2cl.git) registered for path 'tools/git2cl'
       > Cloning into '/nix/store/rm28gnm0z97sx3sjhwbs2imdl7zzkzki-openocd-8e3c38f/jimtcl'...
       > Cloning into '/nix/store/rm28gnm0z97sx3sjhwbs2imdl7zzkzki-openocd-8e3c38f/src/jtag/drivers/libjaylink'...
       > Cloning into '/nix/store/rm28gnm0z97sx3sjhwbs2imdl7zzkzki-openocd-8e3c38f/tools/git2cl'...
       > Submodule path 'jimtcl': checked out '0aa0fb4e3a38d38a49de9eb585d93d63a370dcf6'
       > Submodule path 'src/jtag/drivers/libjaylink': checked out '9aa7a5957c07bb6e862fc1a6d3153d109c7407e4'
       > Submodule path 'tools/git2cl': checked out '8373c9f74993e218a08819cbcdbab3f3564bbeba'
       > fatal: not a git repository (or any of the parent directories): .git
       For full logs, run 'nix log /nix/store/yfk100p5q966a60yyrjdc9yh8jjasv7k-openocd-8e3c38f.drv'.
error: 1 dependencies of derivation '/nix/store/nn00cr8abfghn9v7skknm7vydsjr0zb5-openocd-rp2040-0.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0qm5438adh5g0dyppllykn8w09rv86wb-review-shell.drv' failed to build
1 package failed to build:
openocd-rp2040
```

I don't understand the issue. It seems that a `.git` folder is missing...

Can I force push the newest version of the PR with nixpkgs-review failing or should I wait?
