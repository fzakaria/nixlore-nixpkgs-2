From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Sat, 06 Mar 2021 08:59:51 +0000
Message-ID: <95863.rc588856292@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r588856292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14603,6 +14603,8 @@ in
>  
>    pybind11 = pythonPackages.pybind11;
>  
> +  pylode = python3Packages.callPackage ../misc/pylode { };

Although there's a counter example here right above, there's a sort of agreement to not use a `callPackage` that's out of scope. Meaning that in this case I'd suggest to use regular `callPackage` here and inside the file to use:

```nix
python3.pkgs.buildPythonApplication {
  # ...
}
```
