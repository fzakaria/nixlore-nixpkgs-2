From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Thu, 09 Sep 2021 15:12:24 +0000
Message-ID: <137186.rc705443018@nixpkgs.nixlore.dev>
In-Reply-To: <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r705443018
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -0,0 +1,80 @@
> [...]
> +  pname = "lemmy-ui";
> +  version = "0.12.2";
> +  src = builtins.fetchGit {
> +    url = "https://github.com/LemmyNet/lemmy-ui";
> +    rev = "cb1df009c10f089753b47c0e2398acf8d594ba54";
> +    ref = "main";
> +    submodules = true;
> +  };

Maybe we can just use `fetchFromGitHub`, check how other packages are doing this (for example we can use `rev = version;` and `fetchSubmodules = true;`).
