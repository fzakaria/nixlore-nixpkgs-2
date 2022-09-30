From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pattypan: init at 22.03
Date: Fri, 30 Sep 2022 13:27:09 +0000
Message-ID: <193698.rc984591944@nixpkgs.nixlore.dev>
In-Reply-To: <193698.rc984578360@nixpkgs.nixlore.dev>
References: <193698@nixpkgs.nixlore.dev> <193698.rc984578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193698#discussion_r984591944
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pattypan/default.nix b/pkgs/applications/misc/pattypan/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ copyDesktopItems jdk ant makeWrapper ];
> +  buildInputs = [ (lib.getLib dconf) ];
> +
> +  buildPhase = ''
> +  export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF8"
> +  ant

When you overwrite `buildPhase`, you should make sure that you still call `runHook preBuild` before the build phase, and `runHook postBuild` after the build.

This allows user to override the derivation to more easily customize the build if they want to.
