From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 20:48:16 +0000
Message-ID: <192639.rc979054141@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979054141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -50,13 +53,59 @@ let
>    fArgs = removeAttrs args [ "buildAttrs" "fetchAttrs" "removeRulesCC" ];
>    fBuildAttrs = fArgs // buildAttrs;
>    fFetchAttrs = fArgs // removeAttrs fetchAttrs [ "sha256" ];
> +  bazelCmd = { cmd, additionalFlags, targets }:
> +    if targets == [ ] then "" else
> +      ''
> +          # Bazel sandboxes the execution of the tools it invokes, so even though we are
> +          # calling the correct nix wrappers, the values of the environment variables

```suggestion
    lib.optionalString (targets != [ ]) ''
      # Bazel sandboxes the execution of the tools it invokes, so even though we are
      # calling the correct nix wrappers, the values of the environment variables
```
in nix files we use 2 spaces to intend
