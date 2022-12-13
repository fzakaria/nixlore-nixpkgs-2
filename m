From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 13 Dec 2022 22:12:34 +0000
Message-ID: <197613.rc1047805071@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1047805071
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -1,37 +1,93 @@
> [...]
> +    hash = "sha256-RqdnX0oYUmJAzF3FAKHOUNMY5m8FN63c4Z/VBfJrupI=";
>    };
>  
> -  # integration tests require network access
> -  doCheck = false;
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/site/yarn.lock";
> +    sha256 = "sha256-0tZZK25bczcs4wISF5uqvbBsZ1zdKdj5GpnGSiWdNXI=";

nit
```suggestion
    hash = "sha256-0tZZK25bczcs4wISF5uqvbBsZ1zdKdj5GpnGSiWdNXI=";
```
