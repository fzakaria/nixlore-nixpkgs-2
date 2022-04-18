From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 19:41:32 +0000
Message-ID: <169148.c1101700803@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101700803
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela good catch, the error was from:

```
error: builder for '/nix/store/3lkqnld0v4lawr7dq1phy1lrx7wbnkws-nccl-2.7.8-1-cuda-11.5.drv' failed with exit code 2;
```

I was trying to build `python3Packages.jaxlib` with `config.cudaSupport = true`


...after updating `versions.toml` and removing `inherit ... cudaPackages` for jaxlib and jaxlib-build
