From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.melpaBuild: package-build: 2018-10-05 -> 2021-04-13
Date: Wed, 28 Jul 2021 07:42:43 +0000
Message-ID: <129458.c888089804@nixpkgs.nixlore.dev>
In-Reply-To: <129458@nixpkgs.nixlore.dev>
References: <129458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129458#issuecomment-888089804
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a pattern I was using for some external emacs packages that now seem to fail. I probably just need to update my build files. Checking in nixpkgs for examples of how to do so I found a [manually defined `matrix-client`][matrix-client] that uses the same pattern and fails in the same way, with the error message:

```
$ nix-build -A emacsPackages.matrix-client
these derivations will be built:
  /nix/store/i5bpsznq5fjydcqbvn5arkgjawy3xkrp-emacs-matrix-client-0.3.0.drv
[...]
building
installing
Opening input file: No such file or directory, /private/tmp/nix-build-emacs-matrix-client-0.3.0.drv-0/packages/matrix-client-0.3.0.tar
builder for '/nix/store/i5bpsznq5fjydcqbvn5arkgjawy3xkrp-emacs-matrix-client-0.3.0.drv' failed with exit code 255
```

And double checking, reverting 9140d4b06ff09bce8dd8e384eeef832e7811d288 is sufficient to build `emacsPackages.matrix-client`.

[matrix-client]: 
https://github.com/NixOS/nixpkgs/blob/e3360c9e1667e6d26e192c183deaa785c893d4f5/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix#L137
