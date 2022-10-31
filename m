From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dyndns: use toPythonApplication (fixes #198736)
Date: Mon, 31 Oct 2022 22:15:39 +0000
Message-ID: <198739.rc1009918685@nixpkgs.nixlore.dev>
In-Reply-To: <198739.patch.81bc5f7e4f9d@nixpkgs.nixlore.dev>
References: <198739@nixpkgs.nixlore.dev> <198739.patch.81bc5f7e4f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198739#discussion_r1009918685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflare-dyndns/default.nix b/pkgs/applications/networking/cloudflare-dyndns/default.nix
> @@ -11,7 +11,7 @@
>  , requests
>  }:
>  
> -buildPythonApplication rec {
> +buildPythonPackage rec {

This is a client and not so much a module. I would like to suggest to keep it as application (`buildPythonApplication`) but update to the stype which is preferred nowadays.

```suggestion
python3.pkgs.buildPythonApplication rec {
```

`all-packages.nix` should be updated.

```nix
  cloudflare-dyndns = callPackage ../applications/networking/cloudflare-dyndns { };
```
