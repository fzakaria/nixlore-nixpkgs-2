From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 20:54:15 +0000
Message-ID: <192639.rc979057597@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979057597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -181,51 +231,28 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
> +          bazelCmd {
> +            cmd = "test";
> +            additionalFlags =
> +              ["--test_output=errors"] ++  bazelTestFlags;
> +            targets = bazelTestTargets;
> +          }
> +        }
> +        runHook postCheck

```suggestion
    runHook preCheck

    ${bazelCmd {
      cmd = "test";
      additionalFlags = ["--test_output=errors"] ++ bazelTestFlags;
      targets = bazelTestTargets;
    }}

    runHook postCheck
```
