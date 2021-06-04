From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] home-assistant: 2021.5.5 -> 2021.6.3
Date: Fri, 04 Jun 2021 08:36:13 +0000
Message-ID: <125445.rc645395408@nixpkgs.nixlore.dev>
In-Reply-To: <125445.patch.85998d1b02f8@nixpkgs.nixlore.dev>
References: <125445@nixpkgs.nixlore.dev> <125445.patch.85998d1b02f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125445#discussion_r645395408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -215,7 +242,9 @@ in with py.pkgs; buildPythonApplication rec {
>      voluptuous
>      voluptuous-serialize
>      yarl
> -  ] ++ componentBuildInputs ++ extraBuildInputs;
> +  ] ++ lib.optionals (pythonOlder "3.9") [
> +    backports-zoneinfo
> +  ]++ componentBuildInputs ++ extraBuildInputs;

```suggestion
  ] ++ componentBuildInputs ++ extraBuildInputs;
```
