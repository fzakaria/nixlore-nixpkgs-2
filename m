From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: use custom git
Date: Mon, 13 Nov 2023 11:22:52 +0000
Message-ID: <254217.rc1390982548@nixpkgs.nixlore.dev>
In-Reply-To: <254217.patch.79a9ef3f2630@nixpkgs.nixlore.dev>
References: <254217@nixpkgs.nixlore.dev> <254217.patch.79a9ef3f2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254217#discussion_r1390982548
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -176,16 +178,15 @@ let
>      MALLOC_ARENA_MAX = "2";
>    } // cfg.extraEnv;
>  
> -  runtimeDeps = with pkgs; [

You can do this in the gitlab package:
```
  # This 11 should be more or less in sync with https://gitlab.com/gitlab-org/gitlab/-/blob/master/lib/gitlab.rb#L36
  postPatch = ''
    echo '${lib.substring 0 11 data.rev}' > REVISION
  '';
```
and remove git from all runtime inputs except gitlab-config :smirk:
