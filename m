From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.16.0 -> 1.17.1
Date: Tue, 04 May 2021 19:09:13 +0000
Message-ID: <121705.rc626035862@nixpkgs.nixlore.dev>
In-Reply-To: <121705.patch.f4b14d5c95cd@nixpkgs.nixlore.dev>
References: <121705@nixpkgs.nixlore.dev> <121705.patch.f4b14d5c95cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121705#discussion_r626035862
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -1,36 +1,61 @@
> [...]
> +, git
> +}:
>  
> -in python.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "esphome";
> -  version = "1.16.0";
> +  version = "1.17.0";

Support seems to be limited to [Python > 3.7](https://github.com/esphome/esphome/blob/dev/setup.py#L77).

```suggestion
  version = "1.17.0";
  disabled = pythonOlder "3.7";
  
```

Or setting it to "3.8" to avoid issues with `asyncmock` which would probably be needed as `checkInputs` for Python 3.7 if one want to run it with a older Python release.
