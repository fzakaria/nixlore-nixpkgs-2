From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvisor: Depends on Go 1.14
Date: Wed, 19 May 2021 13:03:33 +0000
Message-ID: <123601.c844085548@nixpkgs.nixlore.dev>
In-Reply-To: <123601@nixpkgs.nixlore.dev>
References: <123601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123601#issuecomment-844085548
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further, I tried updating gvisor and it just doesn't work at all. I think this package needs some work.

```nix
{
  virtualisation.cri-o = {
    enable = true;
    extraPackages = with pkgs; [
      ((gvisor.override { go = go_1_16; }).overrideAttrs (oldAttrs: {
        src = fetchFromGitHub {
          owner = "google";
          repo = "gvisor";
          rev = "release-20210510.0";
          sha256 = "0cqm0mqzd377mln6jqf99w5gncbk889qyl6yv6brbmrm7hydalz4";
        };
      }))
    ];
    runtime = "crun";
  };
}
```

Build fails with

```
ERROR: no such package '@coral_crosstool//': java.io.IOException: Error downloading [https://github.com/google-coral/crosstool/archive/142e930ac6bf1295ff3ba7ba2b5b6324dfb42839.tar.gz] to /build/output/external/coral_crosstool/temp9208542546138715886/142e930ac6bf1295ff3ba7ba2b5b6324dfb42839.tar.gz: Unknown host: github.com
```
