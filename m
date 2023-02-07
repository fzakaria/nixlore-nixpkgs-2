From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Tue, 07 Feb 2023 04:45:20 +0000
Message-ID: <197885.c1420195163@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1420195163
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the help, I got rid of the runtime error with your help.
I needed to use override and not override attrs, so for anyone else I needed
```
          (let torchWithRocm = python3Packages.torchWithRocm;
            in
          openai-whisper.override {
            torch = torchWithRocm;
            transformers = python3Packages.transformers.override {
              torch = torchWithRocm;
            };
          })
```

However, now when I run the program, It seems to get stuck.

I was looking at the gputargets inside hip, and indeed mine is missing (I've got gfx90c)
Do you think it would be okay to add it ?
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/hip/default.nix#L166
The comment looks old, and looking at the supported GPUs, all the gfx9 should be included https://community.amd.com/t5/knowledge-base/amd-rocm-hardware-and-software-support-document/ta-p/489937
Is there anything to watch out for ?
Let me know if you think I've missed something.
