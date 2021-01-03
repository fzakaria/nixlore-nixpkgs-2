From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosqlite: 0.12.0 -> 0.16.0
Date: Sun, 03 Jan 2021 21:45:31 +0000
Message-ID: <108308.rc551058186@nixpkgs.nixlore.dev>
In-Reply-To: <108308.patch.09912d69141a@nixpkgs.nixlore.dev>
References: <108308@nixpkgs.nixlore.dev> <108308.patch.09912d69141a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108308#discussion_r551058186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosqlite/default.nix b/pkgs/development/python-modules/aiosqlite/default.nix
> @@ -1,32 +1,31 @@
> [...]
>    checkInputs = [
>      aiounittest
> +    pytestCheckHook
> +    typing-extensions
>    ];
>  
> +  # tests are not pick-up automatically by the hook
> +  pytestFlagsArray = [ "aiosqlite/tests/*.py" ];

Did you try:

```
preTest = ''
  cd aiosqlite
'';
```
