From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Don't use bundled ripgrep by default
Date: Fri, 24 Dec 2021 12:51:11 +0000
Message-ID: <151918.rc775005979@nixpkgs.nixlore.dev>
In-Reply-To: <151918.rc774817027@nixpkgs.nixlore.dev>
References: <151918@nixpkgs.nixlore.dev> <151918.rc774817027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151918#discussion_r775005979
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

I would still prefer this being setting to `true` by default. My main concern here is difference in ripgrep versions causing issues or invaliding bug reports to upstream.

Folks who need this flag (like your case) will have to explicitly opt-in, and in this case they will probably disable this flag first before reporting issues upstream.
