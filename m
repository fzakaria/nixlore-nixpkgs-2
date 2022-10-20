From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Thu, 20 Oct 2022 22:17:38 +0000
Message-ID: <196940.c1286219738@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286219738
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easiest way is probably run the hydra jobset defined at `pkgs/top-level/release-r.nix` with `x86_64-darwin` set. If you don't have/want a hydra server then you can get a list of derivations to build by using the evaluator out of the `hydra` package:
```
hydra-eval-jobs -I . pkgs/top-level/release-r.nix --arg supportedSystems '["x86_64-darwin"]'
```
This will dump JSON to stdout containing details about each of the packages, including the derivation path. If you pull out the derivation paths (e.g., with `jq -r '.[]|.drvPath`) you can then build them with `nix-build`.
