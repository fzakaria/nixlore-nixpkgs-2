From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 22 Dec 2020 20:22:41 +0000
Message-ID: <99330.rc547490324@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc543758940@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc543758940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r547490324
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    # Get latest version of launcher jar
> +    # e.g. org.eclipse.equinox.launcher_1.5.800.v20200727-1323.jar
> +    launcher="$(ls $out/share/java/plugins/org.eclipse.equinox.launcher_* | sort -V | tail -n1)"
> +
> +    # jdt-language-server needs to write to config location, so we create a temp
> +    # directory each time and copy the config_linux/ file there
> +    runtime_dir=/tmp/jdt-language-server

Yeah,  so it's not documented that well, and I wasn't sure if this should be the project directory or some cache directory. I found some examples of how it's run in other packages:

* [emacs-lsp/lsp-java](https://github.com/emacs-lsp/lsp-java/blob/f43b00acd86801aff76c9cdc01f9d7f4b83bf14f/lsp-java.el#L686) passes `$user-emacs-directory/workspace` (I think this would be `~/.config/emacs/workspace`, but I'm not an emacs user so not sure)
* [vscode-java](https://github.com/redhat-developer/vscode-java/blob/78fc024267ff4ce2b1a27de1143c0fb6febec098/src/javaServerStarter.ts#L126) seems to use the workspace directory, which I think isn't exactly the project, but closer to that than a global cache directory.

I actually wonder if it makes more sense to omit of the arguments passed to the jar, since various users and applications may want to do this differently.
