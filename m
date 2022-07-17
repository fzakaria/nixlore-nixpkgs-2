From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/admin/salt: Fix with ZeroMQ 23.0.0 and newer
Date: Sun, 17 Jul 2022 11:44:51 +0000
Message-ID: <179930.rc922819906@nixpkgs.nixlore.dev>
In-Reply-To: <179930.patch.bd2caca375c2@nixpkgs.nixlore.dev>
References: <179930@nixpkgs.nixlore.dev> <179930.patch.bd2caca375c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179930#discussion_r922819906
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -29,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    patches = [
>      ./fix-libcrypto-loading.patch
> +    ./fix-newer-zeromq.patch

Oh sorry, I wrote an inline comment and didn’t notice that it wasn’t submitted.
Can you use `fetchpatch` instead of copying the patch into nixpkgs?

Something like this should work:
```nix
(fetchpatch {
  url = "https://github.com/saltstack/salt/commit/6ec8b90e402ff3fa8f27c7da70ece898592416bc.patch";
  hash = "…";
})
```
