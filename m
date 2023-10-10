From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: Change updateScript
Date: Tue, 10 Oct 2023 16:55:16 +0000
Message-ID: <260017.rc1352958939@nixpkgs.nixlore.dev>
In-Reply-To: <260017.patch.5987f095ef0c@nixpkgs.nixlore.dev>
References: <260017@nixpkgs.nixlore.dev> <260017.patch.5987f095ef0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260017#discussion_r1352958939
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -104,9 +103,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    passthru = {
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -    };
> +    updateScript = ./update.sh;

```suggestion
    updateScript = nix-update-script { };
```

This also passes the criterion `running the script on v0.6pre18 updates to v0.6, and v0.6 stays the same`.
