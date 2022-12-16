From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lima: 0.13.0 -> 0.14.2
Date: Fri, 16 Dec 2022 16:14:49 +0000
Message-ID: <206285.c1355158243@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285#issuecomment-1355158243
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built and tested successfully (via colima and docker/docker-compose) on `x86_64-darwin`.
> 
> But ofborg says `lima.passthru.tests on aarch64-darwin` failed:
> 
> ```
> > building
> > mkdir -p _output/bin
> > cp -a ./cmd/lima _output/bin/lima
> > # The hostagent must be compiled with CGO_ENABLED=1 so that net.LookupIP() in the DNS server
> > # calls the native resolver library and not the simplistic version in the Go library.
> > CGO_ENABLED=1 go build -ldflags="-s -w -X github.com/lima-vm/lima/pkg/version.Version=v0.14.1" -tags "no_vz" -o _output/bin/limactl ./cmd/limactl
> > codesign --entitlements vz.entitlements -s - ./_output/bin/limactl
> > libc++abi: terminating with uncaught exception of type std::runtime_error: file is already signed. pass -f to sign regardless.
> > make: *** [Makefile:182: codesign] Abort trap: 6
> ```

I have a little feeling that it may be because the binary was already built and not cleaned up or something like that. I added a `rm -rf _output` and will try again.
