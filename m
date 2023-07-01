From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sunshine (with CUDA enabled)
Date: Sat, 01 Jul 2023 17:36:47 +0000
Message-ID: <240795.c1616015395@nixpkgs.nixlore.dev>
In-Reply-To: <240795@nixpkgs.nixlore.dev>
References: <240795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240795#issuecomment-1616015395
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I applied the change in that PR myself:

```
sunshine.override {
  cudaSupport = true;
  stdenv = cudaPackages.backendStdenv;
}
```

and it works!
