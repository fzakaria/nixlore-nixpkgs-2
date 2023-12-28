From: "dltacube" <dltacube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Thu, 28 Dec 2023 06:00:59 +0000
Message-ID: <257760.c1870851898@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1870851898
X-GitHub-Login: dltacube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a proper fix but ran into the following errors:
* complained about it using gcc 12 rather than version 11
* passing `-DALLOW_UNSUPPORTED_COMPILER=ON` to gcc had no impact on nvcc
* overriding `nativeBuildInputs` to use `super.gcc11` yielded other errors
* complained about git not being found, so I added that in an overlay
* proceeds to run the git command except it's not in any git folder so it has no effect
* here's what I'm left with and it works for some reason w/ gpu usage (checked w/ nvtop)

```
    (self: super: {
      llama-cpp = super.llama-cpp.overrideAttrs (oldAttrs: {
        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ super.git ];
      });
    })
    (self: super: {
      llama-cpp = super.llama-cpp.override (args: {
        openclSupport = true;
        openblasSupport = false;
      });
    })
```

I don't think that first overlay is doing much of anything.

Globally, cuda support is not turned on. Just thought I'd leave this here in case someone else stumbles on this issue. I'm also not using unstable.
