From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Sun, 30 Oct 2022 22:15:47 +0000
Message-ID: <198040.c1296363132@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#issuecomment-1296363132
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The problem with the current approach of patchelfing is that it's dynamically linked to libraries in the current state of the nix store, so if you GC it should break, I think? Too much manual work for a barely functioning implementation.

While that's true, AFAIK most (if not all) plugins are statically linked, which means that we may be able to get away with changing the interpreter path.

As an example:

```
automatically fixing dependencies for ELF files
{'ignore_missing': [],
 'libs': [PosixPath('/nix/store/0ar5nxp6964vivlgr4941bczkh4yd9ag-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/ha3f2z6zjnynpsvsjd46xac7mp495njg-binutils-wrapper-2.38/lib'),
          PosixPath('/nix/store/znb6j5v3qxidnyghz6ab17k5rfn8z0s6-mattermost-plugin/lib'),
          PosixPath('/nix/store/ra2b0db3n9m6ip5sldh71brbp5says7i-mattermost-plugin/lib'),
          PosixPath('/nix/store/fj2b7w4f8hmbhqw4f4qkbk246hp2zc11-mattermost-plugin/lib'),
          PosixPath('/nix/store/s1q7xks8b3z8k9drw50lsp01kw52g57h-mattermost-plugin/lib'),
          PosixPath('/nix/store/ki9fnw7inx8shswl5n1qfjsa3q77nz67-mattermost-plugin/lib'),
          PosixPath('/nix/store/1jbll3fi6w2q9hm12ka9pamp6w8lkrgv-mattermost-plugin/lib'),
          PosixPath('/nix/store/n3wc89nf45xzdc67k8n8miyvn6279q0q-mattermost-plugin/lib'),
          PosixPath('/nix/store/knssayvl4p7gfapib4wcfhzy14169kva-patchelf-0.14.5/lib'),
          PosixPath('/nix/store/59jmzisg8fkm9c125fw384dqq1np602l-move-docs.sh/lib'),
          PosixPath('/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/bkxq1nfi6grmww5756ynr1aph7w04lkk-strip.sh/lib'),
          PosixPath('/nix/store/bnj8d7mvbkg3vdb07yz74yhl3g107qq5-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/8zxndz5ag0p6s526c2xyllhk1nrn4c3i-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wlwcf1nw2b21m4gghj70hbg1v7x53ld8-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/lib'),
          PosixPath('/nix/store/wp7kc5y840ldi5sd8j81fj4dabccff2d-binutils-wrapper-2.38/lib'),
          PosixPath('/nix/store/sdn4daj6bsnxm20zkk7m4h8k3w6s6166-mattermost-6.3.6/lib'),
          PosixPath('/nix/store/0ar5nxp6964vivlgr4941bczkh4yd9ag-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/ha3f2z6zjnynpsvsjd46xac7mp495njg-binutils-wrapper-2.38/lib'),
          PosixPath('/nix/store/znb6j5v3qxidnyghz6ab17k5rfn8z0s6-mattermost-plugin/lib'),
          PosixPath('/nix/store/ra2b0db3n9m6ip5sldh71brbp5says7i-mattermost-plugin/lib'),
          PosixPath('/nix/store/fj2b7w4f8hmbhqw4f4qkbk246hp2zc11-mattermost-plugin/lib'),
          PosixPath('/nix/store/s1q7xks8b3z8k9drw50lsp01kw52g57h-mattermost-plugin/lib'),
          PosixPath('/nix/store/ki9fnw7inx8shswl5n1qfjsa3q77nz67-mattermost-plugin/lib'),
          PosixPath('/nix/store/1jbll3fi6w2q9hm12ka9pamp6w8lkrgv-mattermost-plugin/lib'),
          PosixPath('/nix/store/n3wc89nf45xzdc67k8n8miyvn6279q0q-mattermost-plugin/lib'),
          PosixPath('/nix/store/knssayvl4p7gfapib4wcfhzy14169kva-patchelf-0.14.5/lib'),
          PosixPath('/nix/store/59jmzisg8fkm9c125fw384dqq1np602l-move-docs.sh/lib'),
          PosixPath('/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/bkxq1nfi6grmww5756ynr1aph7w04lkk-strip.sh/lib'),
          PosixPath('/nix/store/bnj8d7mvbkg3vdb07yz74yhl3g107qq5-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/8zxndz5ag0p6s526c2xyllhk1nrn4c3i-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wlwcf1nw2b21m4gghj70hbg1v7x53ld8-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/lib'),
          PosixPath('/nix/store/wp7kc5y840ldi5sd8j81fj4dabccff2d-binutils-wrapper-2.38/lib'),
          PosixPath('/nix/store/sdn4daj6bsnxm20zkk7m4h8k3w6s6166-mattermost-6.3.6/lib')],
 'paths': [PosixPath('6254ac711a6762e4074cd35cb896059de49cf0bef23684f27f1eb71a5e0ef276')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of 6254ac711a6762e4074cd35cb896059de49cf0bef23684f27f1eb71a5e0ef276/com.github.scottleedavis.mattermost-plugin-remind/server/dist/plugin-linux-amd64
searching for dependencies of 6254ac711a6762e4074cd35cb896059de49cf0bef23684f27f1eb71a5e0ef276/com.github.scottleedavis.mattermost-plugin-remind/server/dist/plugin-linux-amd64
auto-patchelf: 0 dependencies could not be satisfied
```

So maybe if we include Mattermost's interpreter in the closure somehow, and just patch the interpreters, it should be fine.
