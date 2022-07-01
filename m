From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Fri, 01 Jul 2022 19:28:22 +0000
Message-ID: <178869.c1172655541@nixpkgs.nixlore.dev>
In-Reply-To: <178869@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#issuecomment-1172655541
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hydra jobs for `tests.packageTestsForChannelBlockers` look like this

```
$ ./maintainers/scripts/rebuild-amount.sh  --print HEAD~1
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      5 x86_64-darwin
     11 x86_64-linux

nixos-install-tools.x86_64-linux                                                      /nix/store/mddaircl7p6ka6v30sl3hnbkp30xp22n-nixos-install-tools-22.11pre-git
tests.nixos-functions.nixos-test.x86_64-linux                                         /nix/store/g5wq3p43akl3c0zszp676q4nq5nyh5vv-nixos-system-nixos-test
tests.packageTestsForChannelBlockers.curl.coeurl.x86_64-darwin                        /nix/store/x3x1mq7bfd6rb8hi2r84g5n1mfafpf4h-coeurl-0.2.0
tests.packageTestsForChannelBlockers.curl.coeurl.x86_64-linux                         /nix/store/ja1wpybr47p53il1hrqnajmiisrg56si-coeurl-0.2.0
tests.packageTestsForChannelBlockers.curl.curlpp.x86_64-linux                         /nix/store/mlqrdavazq0pkfvaxz9ksr540pfy7bdb-curlpp-0.8.1
tests.packageTestsForChannelBlockers.curl.fetchpatch.x86_64-linux                     /nix/store/gh62y23d9xjx38xn4mkwfmy6gmpplyw2-source-salted-z09f6i1ny721
tests.packageTestsForChannelBlockers.curl.haskell-curl.x86_64-darwin                  doc=/nix/store/iv8lyrn13x472gxfiv4bbfx2fp007bmi-curl-1.3.8-doc;/nix/store/k2q9dm1sd7pc16ydn3xkn02h700vmkpd-curl-1.3.8
tests.packageTestsForChannelBlockers.curl.haskell-curl.x86_64-linux                   doc=/nix/store/i26k3nsqm5i4w29ywizngkmnyvd9rydd-curl-1.3.8-doc;/nix/store/8id3zbivfiiy856w24675v2i7vrsa7v7-curl-1.3.8
tests.packageTestsForChannelBlockers.curl.nginx-http3.x86_64-linux                    /nix/store/isd4bnd78js04zm4mhhxlbfbdlczf01j-vm-test-run-nginx-http3
tests.packageTestsForChannelBlockers.curl.ocaml-curly.x86_64-darwin                   /nix/store/vs7zsly4b9ynkmky48hipbvrmdamxnxa-ocaml4.13.1-curly-0.2.0
tests.packageTestsForChannelBlockers.curl.ocaml-curly.x86_64-linux                    /nix/store/pr8128y509li57qqzf6misk0a7h18ci4-ocaml4.13.1-curly-0.2.0
tests.packageTestsForChannelBlockers.curl.php-curl.x86_64-linux                       dev=/nix/store/f7pa423hkdpzqvii0xdbk7s3r0ljqczw-php-curl-8.1.7-dev;/nix/store/aijj4f0f6iskri7j0i955f6rvg7f43ls-php-curl-8.1.7
tests.packageTestsForChannelBlockers.curl.pycurl.x86_64-darwin                        /nix/store/8rim82j9akdcq55jrnaj9ggwsz6400bg-python3.10-pycurl-7.45.1
tests.packageTestsForChannelBlockers.curl.pycurl.x86_64-linux                         /nix/store/dyr6m5ac757jvgpvj72w4k6fi3i6r9n6-python3.10-pycurl-7.45.1
tests.packageTestsForChannelBlockers.curl.withCheck.x86_64-darwin                     bin=/nix/store/bc5z41yg99n8f58hjfvrcpp552n872qs-curl-7.83.1-bin;dev=/nix/store/ly0q61iaf2gfssf9aab4mqb3qrgbkil1-curl-7.83.1-dev;devdoc=/nix/store/wik2qchahxksfmdcrgamc5pmdpzhz811-curl-7.83.1-devdoc;man=/nix/store/ccrjr4z4p7l9b5c2h465xbyiwna80w6h-curl-7.83.1-man;/nix/store/81axcdapacnw0dxjrw0f00brqh2x3b9c-curl-7.83.1
tests.packageTestsForChannelBlockers.curl.withCheck.x86_64-linux                      bin=/nix/store/8w50x3ygiymlxmy36gj7y6xsg9kqvnjv-curl-7.83.1-bin;debug=/nix/store/zpf9j93lc3br13wg9adh2la9ksay0npz-curl-7.83.1-debug;dev=/nix/store/zv467z7cq9yl23igax527z64krp4vr4r-curl-7.83.1-dev;devdoc=/nix/store/qfa4ifwbm6sq11qz1q2b924nb986k2q0-curl-7.83.1-devdoc;man=/nix/store/03kkz40l7yc4qgdaf3kp4b86z6zjzzx3-curl-7.83.1-man;/nix/store/qz9lczmn7h5l9gz7yw57kjl1q7msy275-curl-7.83.1
```
