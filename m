From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Don't use bundled ripgrep by default
Date: Fri, 24 Dec 2021 00:04:41 +0000
Message-ID: <151918.rc774817027@nixpkgs.nixlore.dev>
In-Reply-To: <151918.patch.13b07c6139dc@nixpkgs.nixlore.dev>
References: <151918@nixpkgs.nixlore.dev> <151918.patch.13b07c6139dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151918#discussion_r774817027
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -16,6 +16,9 @@
>  # sourceExecutableName is the name of the binary in the source archive, over
>  # which we have no control
>  , sourceExecutableName ? executableName
> +
> +, useBundledRipgrep ? false

I think this would be better set to `true` by default, since using an unbundled RipGrep can probably cause some issues.
