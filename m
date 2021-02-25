From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 25 Feb 2021 06:10:53 +0000
Message-ID: <105026.c785642518@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-785642518
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are lots of packages that were removed from the two evaluations prior to the last one:

* https://hydra.nixos.org/eval/1650100#tabs-removed
* https://hydra.nixos.org/eval/1651247#tabs-removed

Things like Go and Hugo have this in evaluation errors (from the latest evaluation):

* https://hydra.nixos.org/eval/1651395#tabs-errors

```
in job ‘hugo’:
error: --- TypeError --- hydra-eval-jobs
at: (18:1) in file: /nix/store/402rx1ifnn81mji34r8y93mq5gjjm2vi-source/pkgs/build-support/fetchpatch/default.nix

    17| in
    18| fetchurl ({
      | ^
    19|   postFetch = ''

anonymous function at /nix/store/402rx1ifnn81mji34r8y93mq5gjjm2vi-source/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta'
```

I'm not sure how to decipher this, since locally I can build both right from this PR.

If somebody can kick of `libXrandr` evaluation that would be great (I don't have the permissions):

* https://hydra.nixos.org/build/137493175

We'll probably get stuck on #113751 after xrandr for graphical things.
