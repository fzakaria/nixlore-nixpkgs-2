From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update lemmy UI
Date: Fri, 29 Oct 2021 10:11:16 +0000
Message-ID: <143611.rc739108824@nixpkgs.nixlore.dev>
In-Reply-To: <143611.patch.75222dc55e2f@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev> <143611.patch.75222dc55e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611#discussion_r739108824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -5,9 +5,12 @@
> [...]
>  , pkg-config
>  , fetchFromGitHub
> +, fetchYarnDeps
>  }:
>  
>  let
> +  pinData = (builtins.fromJSON (builtins.readFile ./pin.json));
> +

```suggestion
  pinData = importJSON ./pin.json;

```
