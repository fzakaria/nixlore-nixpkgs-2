From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Tue, 04 Oct 2022 14:14:50 +0000
Message-ID: <172736.rc986924733@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.a1cf24939404@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.a1cf24939404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r986924733
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1027,4 +1029,173 @@ rec {
> [...]
> +          # NIX_LOG_FD = "2";
> +
> +          # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1076-L1077
> +          TERM = "xterm-256color";
> +        };
> +
> +
> +      in buildLayeredImage {

```suggestion
      in streamLayeredImage {
```

The implementation and the test should use `streamLayeredImage` for generality.
`buildNixShellImage` should be a simple wrapper.
