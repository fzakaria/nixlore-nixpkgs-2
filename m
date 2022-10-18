From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 18 Oct 2022 13:07:24 +0000
Message-ID: <186316.rc998191693@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r998191693
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -1,35 +1,57 @@
> [...]
> +}:
>  
>  let
> +  pin = lib.importJSON ./pin.json;
>    nodeSources = runCommand "node-sources" {} ''
>      tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
>      mv node-* $out
>    '';

Prefer `srcOnly nodejs` here.
