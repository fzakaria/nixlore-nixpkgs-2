From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 02 Sep 2021 15:49:30 +0000
Message-ID: <136402.c911826549@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911826549
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As "mass-rebuild way" I meant the way to enable OpenCL which I used:
```nix
(super: self: {
  mesa = super.mesa.override { enableOpenCL = true; }
})
```

Here is a single `mesa`, but mass-rebuild.
In the variant in https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911717440 there is no mass-rebuild, but many duplicated files in `mesa` and `mesa_opencl`, because system closure includes them both
It seems possible to end up with a solution without mass-rebuild and duplicated files (which I thought adding an output could be)
