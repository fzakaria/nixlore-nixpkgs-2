From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Wed, 20 Sep 2023 05:28:49 +0000
Message-ID: <255208.c1726995793@nixpkgs.nixlore.dev>
In-Reply-To: <255208@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#issuecomment-1726995793
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build tests.makeBinaryWrapper

testing if the ci fail is actual

x86_64-darwin ci fails

```
error: builder for '/nix/store/zi42bhf8ma8nkmrvbamxcbbjqfk7llqw-make-binary-wrapper-test-basic.drv' failed with exit code 139;
       last 1 log lines:
       > /private/tmp/nix-build-make-binary-wrapper-test-basic.drv-0/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 23: 11162 Segmentation fault: 11  env -i ./wrapped > env.txt
       For full logs, run 'nix log /nix/store/zi42bhf8ma8nkmrvbamxcbbjqfk7llqw-make-binary-wrapper-test-basic.drv'.
building '/nix/store/npr757669f71yiqrp2dha13sfppkw3a7-make-binary-wrapper-test-combination.drv'...
```

https://logs.ofborg.org/?key=nixos/nixpkgs.255208&attempt_id=60e79d85-f81c-4588-941e-d8ff527ad2da

it passed in a another makeBinaryWrapper PR https://github.com/NixOS/nixpkgs/runs/16818083116
