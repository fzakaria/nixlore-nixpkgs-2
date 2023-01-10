From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: 0.25.0 -> 0.26.1
Date: Tue, 10 Jan 2023 15:35:56 +0000
Message-ID: <209934.rc1065933442@nixpkgs.nixlore.dev>
In-Reply-To: <209934.patch.460bec3492cc@nixpkgs.nixlore.dev>
References: <209934@nixpkgs.nixlore.dev> <209934.patch.460bec3492cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209934#discussion_r1065933442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -29,29 +40,28 @@ buildPythonPackage rec {
> [...]
> +    aiohttp
>      requests
>      tqdm
> +  ] ++ lib.optionals (pythonOlder "3.8") [
>      typing-extensions
>    ];
>  
>    passthru.optional-dependencies = {

```suggestion
  passthru.optional-dependencies = rec {
```
