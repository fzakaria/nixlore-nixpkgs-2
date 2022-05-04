From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusk: fix nix-env version parsing
Date: Wed, 04 May 2022 17:30:50 +0000
Message-ID: <170969.rc865097784@nixpkgs.nixlore.dev>
In-Reply-To: <170969.rc864065899@nixpkgs.nixlore.dev>
References: <170969@nixpkgs.nixlore.dev> <170969.rc864065899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170969#discussion_r865097784
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tusk/default.nix b/pkgs/applications/office/tusk/default.nix
> @@ -36,7 +37,7 @@ in appimageTools.wrapType2 rec {
>    multiPkgs = null; # no 32bit needed
>    extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;
>    extraInstallCommands = ''
> -    mv $out/bin/{${name},${pname}}
> +    mv $out/bin/{${pname}-${version},${pname}}
>      mkdir "$out/share"

Nice fix then!
