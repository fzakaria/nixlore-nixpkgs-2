From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Sun, 24 Apr 2022 12:18:33 +0000
Message-ID: <168745.c1107829782@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1107829782
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pytorch = callPackage ../development/python-modules/pytorch {
    # ...
    cudaPackages = pkgs.cudaPackages.overrideScope' (final: prev: { });
}
```

Then `pytorchWithCuda.cudaSupport` results in

```
error: assertion '(cudaSupport -> ((magma).cudaPackages == cudaPackages))' failed
```

...and `pytorch.cudaSupport` evaluates into `false`
