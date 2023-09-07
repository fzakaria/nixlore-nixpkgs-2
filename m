From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Thu, 07 Sep 2023 12:39:50 +0000
Message-ID: <253579.rc1318544774@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317270397@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317270397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1318544774
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "/usr/local" $out
> +  '';
> +
> +  buildPhase = ''
> +    make DESTDIR=$out install
> +  '';
> +
> +  installCheckPhase = ''

Ah sorry I've just had now the idea just now of grepping nixpkgs for `preInstallCheck` and looks like this hook does exist.
```
$ grep -r 'runHook preInstallCheck'
os-specific/linux/sgx/samples/default.nix:      runHook preInstallCheck
os-specific/linux/sgx/samples/default.nix:      runHook preInstallCheck
os-specific/linux/sgx/sdk/default.nix:    runHook preInstallCheck
os-specific/linux/procdump/default.nix:    runHook preInstallCheck
applications/science/logic/sharpsat-td/default.nix:    runHook preInstallCheck
applications/science/electronics/verilog/default.nix:    runHook preInstallCheck
applications/networking/instant-messengers/mikutter/default.nix:    runHook preInstallCheck
applications/networking/cluster/tektoncd-cli/default.nix:    runHook preInstallCheck
applications/networking/cluster/nomad-pack/default.nix:    runHook preInstallCheck
applications/networking/cluster/atmos/default.nix:    runHook preInstallCheck
applications/networking/cluster/k3d/default.nix:    runHook preInstallCheck
applications/networking/cluster/terragrunt/default.nix:    runHook preInstallCheck
applications/networking/cluster/ktunnel/default.nix:    runHook preInstallCheck
applications/networking/cluster/nerdctl/default.nix:    runHook preInstallCheck
applications/networking/cluster/driftctl/default.nix:    runHook preInstallCheck
applications/networking/cluster/octant/default.nix:    runHook preInstallCheck
applications/networking/cluster/waypoint/default.nix:    runHook preInstallCheck
applications/networking/cluster/starboard/default.nix:    runHook preInstallCheck
^C
```

And there's also `postInstallCheck` so you can add those 2 hooks to the `installCheckPhase`
