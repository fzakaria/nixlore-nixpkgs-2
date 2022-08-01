From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-linux" support
Date: Mon, 01 Aug 2022 23:05:49 +0000
Message-ID: <183260.rc934982303@nixpkgs.nixlore.dev>
In-Reply-To: <183260.rc934265254@nixpkgs.nixlore.dev>
References: <183260@nixpkgs.nixlore.dev> <183260.rc934265254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183260#discussion_r934982303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -5,9 +5,12 @@ let
>      if stdenv.isDarwin then {
>        url = "https://s3.amazonaws.com/session-manager-downloads/plugin/${ver}/mac/sessionmanager-bundle.zip";
>        sha256 = "0gr6frdn9jvxnkymkcpvgkqw4z2sac9jdf5qj4hzakq1zkfviazf";
> -    } else {
> +    } else if stdenv.isx86_64 then {

https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/prowlarr/default.nix#L12-L22

> There are four platforms, but three branches, since two share the same binaries.

This can be solved like

```nix
  hash = rec {
    x64-linux = "sha256-NTkb6E0GRofd63TozLPxyNZ6GxO4pAc+MWsUDKWLZDY=";
    arm64-linux = "sha256-eB1Izvf/E0iOGkWt6fSc4oAt1sJ7XTxn/iwDNYz7WkA=";
    x64-osx = "sha256-TAphdcbzbNUZpWYVaHBkhI+RsgxWmI8n8Z6VwYxHXWg=";
    arm64-osx = x64-osx;
  }."${arch}";
```
