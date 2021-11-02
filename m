From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 02 Nov 2021 17:46:48 +0000
Message-ID: <144253.rc741332409@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r741332409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1749,6 +1749,8 @@ in {
>  
>    cozy = callPackage ../development/python-modules/cozy { };
>  
> +  cppe = toPythonModule (pkgs.cppe.override { enablePython = true; });

The python version also needs to be set, or else you will get `pkgs.python3` for all interpreter versions
```suggestion
  cppe = toPythonModule (pkgs.cppe.override {
    enablePython = true;
    python3 = python;
  });
```
