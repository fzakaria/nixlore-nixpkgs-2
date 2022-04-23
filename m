From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pur: 5.4.2 -> 6.1.0
Date: Sat, 23 Apr 2022 15:17:06 +0000
Message-ID: <169864.rc856931704@nixpkgs.nixlore.dev>
In-Reply-To: <169864.patch.0972fd249445@nixpkgs.nixlore.dev>
References: <169864@nixpkgs.nixlore.dev> <169864.patch.0972fd249445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169864#discussion_r856931704
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pur/default.nix b/pkgs/development/tools/pur/default.nix
> @@ -4,25 +4,17 @@
> [...]
> -      click = self.callPackage ../../../development/python2-modules/click/default.nix { };
> -    };
> -  };
> -  inherit (py.pkgs) buildPythonApplication click pytestCheckHook;
> +  inherit (python3.pkgs) buildPythonApplication click pytestCheckHook;
>  in
> -
>  buildPythonApplication rec {

Use `python3.pkgs` and remove the `let...in` as it's no longer needed.

```suggestion
python3.pkgs.buildPythonApplication rec {
```
