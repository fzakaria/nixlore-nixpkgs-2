From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Don't use bundled ripgrep by default
Date: Fri, 24 Dec 2021 10:42:26 +0000
Message-ID: <151918.rc774972517@nixpkgs.nixlore.dev>
In-Reply-To: <151918.rc774817027@nixpkgs.nixlore.dev>
References: <151918@nixpkgs.nixlore.dev> <151918.rc774817027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151918#discussion_r774972517
X-GitHub-Login: Enzime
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

After having a look at Microsoft's `ripgrep` build scripts, I'm still leaning toward setting this to `false` by default as they just include PCRE2 by default (just like our Nix package) https://github.com/microsoft/ripgrep-prebuilt/blob/main/build/build.sh#L28 and I would rather use one less bundled executable if possible.
