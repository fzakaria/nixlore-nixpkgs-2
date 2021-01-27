From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Wed, 27 Jan 2021 19:05:17 +0000
Message-ID: <110184.c768505358@nixpkgs.nixlore.dev>
In-Reply-To: <110184@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#issuecomment-768505358
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following build error for `wodan-irmin`:

```
      ocamlc src/wodan-irmin/.wodan_irmin.objs/byte/wodan_irmin.{cmo,cmt} (exit 2)
(cd _build/default && /nix/store/11xyy5msbabcli88gfrp5dh64n1mp4hb-ocaml-4.10.0/bin/ocamlc.opt -w -40 -g -g -bin-annot -I src/wodan-irmin/.wodan_irmin.objs/byte -I /nix/store/1myqnkifql7mc8ic4sd98ds5q69vbc3f-ocaml4.10.0-wodan-unstable-2020-11-20/lib/ocaml/4.10.0/site-lib/wodan -I /nix/store/1s0nb4rfzhwn0i0xb9hfva3hqnp28ar0-ocaml4.10.0-irmin-chunk-2.3.0/lib/ocaml/4.10.0/site-lib/irmin-chunk -I /nix/store/2pz330gg5xbq21lxy3358a032mlc4fxl-ocaml4.10.0-logs-0.7.0/lib/ocaml/4.10.0/site-lib/logs -I /nix/store/5hnzrqncm02l5r73vfdpd0q3ww1qlqpm-ocaml4.10.0-irmin-2.3.0/lib/ocaml/4.10.0/site-lib/irmin -I /nix/store/865njgmzkbbimsbmss6rqlp35lhp1bfn-ocaml4.10.0-irmin-git-2.3.0/lib/ocaml/4.10.0/site-lib/irmin-git -I /nix/store/kbgylgqi3f0vkwlcil7jm7hsnmyc14jm-ocaml4.10.0-fmt-0.8.9/lib/ocaml/4.10.0/site-lib/fmt -I /nix/store/nz5g64nldcgx87ivr4ddllrs3shwpjls-ocaml4.10.0-lwt-5.3.0/lib/ocaml/4.10.0/site-lib/lwt -I /nix/store/z2yif5iwmmanjnravz2b5x5mkn3ywjx0-ocaml4.10.0-mirage-block-2.0.1/lib/ocaml/4.10.0/site-lib/mirage-block -intf-suffix .ml -no-alias-deps -o src/wodan-irmin/.wodan_irmin.objs/byte/wodan_irmin.cmo -c -impl src/wodan-irmin/wodan_irmin.pp.ml)
File "src/wodan-irmin/wodan_irmin.ml", line 285, characters 7-19:
285 |   (V : Irmin.Type.S)
             ^^^^^^^^^^^^
Error: The module Irmin.Type is an alias for module Repr, which is missing
    ocamlopt src/wodan-irmin/.wodan_irmin.objs/native/wodan_irmin.{cmx,o} (exit 2)
(cd _build/default && /nix/store/11xyy5msbabcli88gfrp5dh64n1mp4hb-ocaml-4.10.0/bin/ocamlopt.opt -w -40 -g -g -g -O3 -I src/wodan-irmin/.wodan_irmin.objs/byte -I src/wodan-irmin/.wodan_irmin.objs/native -I /nix/store/1myqnkifql7mc8ic4sd98ds5q69vbc3f-ocaml4.10.0-wodan-unstable-2020-11-20/lib/ocaml/4.10.0/site-lib/wodan -I /nix/store/1s0nb4rfzhwn0i0xb9hfva3hqnp28ar0-ocaml4.10.0-irmin-chunk-2.3.0/lib/ocaml/4.10.0/site-lib/irmin-chunk -I /nix/store/2pz330gg5xbq21lxy3358a032mlc4fxl-ocaml4.10.0-logs-0.7.0/lib/ocaml/4.10.0/site-lib/logs -I /nix/store/5hnzrqncm02l5r73vfdpd0q3ww1qlqpm-ocaml4.10.0-irmin-2.3.0/lib/ocaml/4.10.0/site-lib/irmin -I /nix/store/865njgmzkbbimsbmss6rqlp35lhp1bfn-ocaml4.10.0-irmin-git-2.3.0/lib/ocaml/4.10.0/site-lib/irmin-git -I /nix/store/kbgylgqi3f0vkwlcil7jm7hsnmyc14jm-ocaml4.10.0-fmt-0.8.9/lib/ocaml/4.10.0/site-lib/fmt -I /nix/store/nz5g64nldcgx87ivr4ddllrs3shwpjls-ocaml4.10.0-lwt-5.3.0/lib/ocaml/4.10.0/site-lib/lwt -I /nix/store/z2yif5iwmmanjnravz2b5x5mkn3ywjx0-ocaml4.10.0-mirage-block-2.0.1/lib/ocaml/4.10.0/site-lib/mirage-block -intf-suffix .ml -no-alias-deps -o src/wodan-irmin/.wodan_irmin.objs/native/wodan_irmin.cmx -c -impl src/wodan-irmin/wodan_irmin.pp.ml)
File "src/wodan-irmin/wodan_irmin.ml", line 285, characters 7-19:
285 |   (V : Irmin.Type.S)
             ^^^^^^^^^^^^
Error: The module Irmin.Type is an alias for module Repr, which is missing
```

`repr` should be propagated, so I'm not quite sure what the issue here is. @ehmry any ideas?
