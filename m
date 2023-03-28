From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Tue, 28 Mar 2023 13:28:30 +0000
Message-ID: <223117.rc1150614015@nixpkgs.nixlore.dev>
In-Reply-To: <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1150614015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -1,72 +1,64 @@
> [...]
>  
> -  src = fetchFromGitLab {
> -    owner = "famedly";
> -    repo = "fluffychat";
> -    rev = "v${version}";
> -    hash = "sha256-PJH3jMQc6u9R6Snn+9rNN8t+8kt6l3Xt7zKPbpqj13E=";
> +  src = fetchzip {
> +    url = "https://gitlab.com/api/v4/projects/16112282/packages/generic/fluffychat/${version}/fluffychat-${platformUrl}.tar.gz";

```suggestion
    url = "https://gitlab.com/api/v4/projects/16112282/packages/generic/fluffychat/${version}/fluffychat-${platformMap.${stdenv.hostPlatform.system}}.tar.gz";
```
