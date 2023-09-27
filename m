From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Wed, 27 Sep 2023 14:28:34 +0000
Message-ID: <255009.rc1338705080@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1333013464@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1333013464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1338705080
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -39,11 +40,11 @@ stdenv.mkDerivation rec {
> [...]
>      pname = "${pname}-modules";
> -    inherit src version;
> +    inherit src version yarnHash;
>  
>      yarnOfflineCache = fetchYarnDeps {
>        yarnLock = "${src}/yarn.lock";
> -      sha256 = "sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA=";
> +      hash = yarnHash;

@SuperSandro2000 imho no, because different tools are generating these strings and it's much simpler to assume that the file can be completely overwritten
