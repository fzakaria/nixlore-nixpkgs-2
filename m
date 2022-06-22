From: "rbtmcl" <rbtmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Wed, 22 Jun 2022 22:41:27 +0000
Message-ID: <162593.c1163720204@nixpkgs.nixlore.dev>
In-Reply-To: <162593@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#issuecomment-1163720204
X-GitHub-Login: rbtmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

i tried your patch and it works like charm. Thanks so much for tackling this build-jabref-from-source thing. I have also tried this before, but gave up very quickly.

In the past I used the derivation from 21.11 with a small modification to make the Firefox plugin work. Glad to see, that you already fixed this.

Unfortunately, `$out/opt/jabref/lib/jabrefHost.py` and `$out/bin/.Jabref-wrapped` don't work together out of the box - at least at my machine (nixos 22.05,  x86_64-linux). I got some weird error message in the Browser Console. Something like
```
JabRef: Got success response from JabRef with details  
b"/nix/store/vkrhnpbqy7iyzciyjr4wzjfvcxf8n0gh-jabref-5.6/bin/.JabRef-wrapped: line 238: @techreport{wesselkamp_misleading_2022,: command not found\n/nix/store/vkrhnpbqy7iyzciyjr4wzjfvcxf8n0gh-jabref-5.6/bin/.JabRef-wrapped: line 239: title: command not found\n/nix/store/vkrhnpbqy7iyzciyjr4wzjfvcxf8n0gh-jabref-5.6/bin/.JabRef-wrapped: line 240: url: command not found\n/nix/store/vkrhnpbqy7iyzciyjr4wzjfvcxf8n0gh-jabref-5.6/bin/.JabRef-wrapped: line 241: doi: command not found\n/nix/store/vkrhnpbqy7iyzciyjr4wzjfvcxf8n0gh-jabref-5.6/bin/.JabRef-wrapped: eval: line 242: syntax error near unexpected token `('\n/nix/store/vkrhnpbqy7iyzciyjr4wzjfvcxf8n0gh-jabref-5.6/bin/.JabRef-wrapped: eval: line 242: `\tabstract = {Generative adversarial networks (GANs) have made remarkable progress in synthesizing realistic-looking images that effectively outsmart even humans. Although several detection methods can recognize these deep fakes by checking for image artifacts from the generation process, multi…
```
To make it work again I applied the following change to `jabrefHost.py`
```diff
77c77
<     cmd = str(JABREF_PATH).split() + ["--importBibtex", r"{}".format(data)]
---
>     cmd = str(JABREF_PATH).split() + ["--importBibtex", r"'{}'".format(data)]
```
by adding the following line to the `installPhase`.
```bash
sed -i "s/r\"{}\"/r\"'{}'\"/g" $out/opt/jabref/lib/jabrefHost.py
```
At the moment I am not sure which of the two files is the root cause. Unfortunately, I don't have time to investigate this further in the next few days. Nevertheless, I did not want to withhold this from you.

Cheers
