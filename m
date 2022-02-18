From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Fri, 18 Feb 2022 20:15:46 +0000
Message-ID: <147329.c1045124091@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-1045124091
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before and after of the mesa pr
```
# Before
$ nix path-info "/nix/store/vv0d3wv4fd8902y7dbyh8gxsp4zw8f2z-mesa-21.3.5-drivers" --json | jq'.[] | .narSize' | numfmt --to=iec-i --suffix=B
540MiB
# After
$ nix path-info "/nix/store/kqq8idpf2s171mrhjb69iqhbl1i5awhg-mesa-21.3.5-drivers" --json | jq'.[] | .narSize' | numfmt --to=iec-i --suffix=B
134MiB
```
