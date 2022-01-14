From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-facebook: Remove max version requirements.
Date: Fri, 14 Jan 2022 20:09:35 +0000
Message-ID: <154067.rc785142090@nixpkgs.nixlore.dev>
In-Reply-To: <154067.patch.16e552207519@nixpkgs.nixlore.dev>
References: <154067@nixpkgs.nixlore.dev> <154067.patch.16e552207519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154067#discussion_r785142090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
> @@ -30,9 +30,13 @@ python3.pkgs.buildPythonPackage rec {
>      ruamel-yaml
>      unpaddedbase64
>      yarl
> +    zstandard
>    ] ++ lib.optional enableSystemd systemd;
>  
> -  doCheck = false;
> +  patchPhase = ''

```suggestion
  postPatch  = ''
```
