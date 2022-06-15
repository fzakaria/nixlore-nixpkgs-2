From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-sh: init at unstable-2022-05-19
Date: Wed, 15 Jun 2022 06:58:46 +0000
Message-ID: <177673.rc897604029@nixpkgs.nixlore.dev>
In-Reply-To: <177673.rc897351555@nixpkgs.nixlore.dev>
References: <177673@nixpkgs.nixlore.dev> <177673.rc897351555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177673#discussion_r897604029
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/discord-sh/default.nix b/pkgs/tools/networking/discord-sh/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  runtimeInputs = [
> +    curl
> +    jq
> +    coreutils
> +  ];

Technically, but this is still an impurity that is dependent on the consumer's $PATH, which we are bypassing here. The way it is now, with `coreutils` specified means that even if the user has screwed with their $PATH, this script will continue to work. It's better to specify it like this. I also did it here github.com/NixOS/nixpkgs/pull/172373.
