From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Fri, 26 Nov 2021 13:36:11 +0000
Message-ID: <147483.rc757501809@nixpkgs.nixlore.dev>
In-Reply-To: <147483.patch.670599a05aa7@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev> <147483.patch.670599a05aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#discussion_r757501809
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -179,10 +179,13 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
> +      --replace "async_timeout==3.0.1" "async_timeout" \
> +      --replace "awesomeversion==21.10.1" "awesomeversion" \
> +      --replace "aiohttp==3.7.4.post0" "aiohttp" \
>        --replace "bcrypt==3.1.7" "bcrypt" \
>        --replace "pip>=8.0.3,<20.3" "pip" \
>        --replace "pyyaml==6.0" "pyyaml" \
> -      --replace "yarl==1.6.3" "yarl==1.7.0"
> +      --replace "yarl==1.6.3" "yarl"

This is just me thinking loudly here, but maybe we could have a function to relax Python dependencies (or even something that is part of `buildPython{Module,Application}`) since this is a pretty common pattern in nixpkgs :thinking: ?

Something like:

```
relaxSetuppyDependencies = [
  "async_timeout"
  "awesomeversion"
  ...
];
```
