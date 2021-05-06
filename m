From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Thu, 06 May 2021 22:12:01 +0000
Message-ID: <121400.c833905745@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-833905745
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh. Backporting the 1.8 version fails to build:

```
Building subPackage ./cmd/tailscale
cmd/tailscale/cli/web.go:10:2: cannot find package "." in:
        /build/source/vendor/embed
error: builder for '/nix/store/cpfnky7vnj4sil9bx9c631mlki65xz07-tailscale-1.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/62b3wvqwxb0f3bvxfnn1pnri7nki4n3p-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 1620323390 of file source/wgengine/winnet/winnet_windows.go
       > patching sources
       > configuring
       > building
       > Building subPackage ./cmd/tailscale
       > cmd/tailscale/cli/web.go:10:2: cannot find package "." in:
       >   /build/source/vendor/embed
       For full logs, run 'nix log /nix/store/cpfnky7vnj4sil9bx9c631mlki65xz07-tailscale-1.8.0.drv'.
```

@danderson Do you have any idea what could have gone wrong here? Especially, how is the go packaging different on 20.09 compared to unstable? I'm confused. :)
