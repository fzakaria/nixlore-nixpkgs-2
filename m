From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Sun, 07 Aug 2022 12:56:18 +0000
Message-ID: <176557.rc939663737@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r939663737
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
> @@ -0,0 +1,255 @@
> [...]
> +          ```
> +        '';
> +      };
> +    };
> +  };
> +
> +  choiceModule = decisionName: extendModules: { name, ... }: {
> +    options = {

Maybe

```suggestion
    options = {
      enable = ...
```

An easier way to filter out nonsensical/unsupported combinations. eg https://github.com/hercules-ci/nixpkgs/pull/1/commits/9610f6ff9f4d4225e05eba499710146cc35a3eba#r939663904
