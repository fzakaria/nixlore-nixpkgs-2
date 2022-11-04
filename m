From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.0.1 -> 4.8.3
Date: Fri, 04 Nov 2022 12:48:01 +0000
Message-ID: <198791.rc1013983560@nixpkgs.nixlore.dev>
In-Reply-To: <198791.rc1013502445@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev> <198791.rc1013502445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791#discussion_r1013983560
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/build-vscode-nogit.patch b/pkgs/servers/code-server/build-vscode-nogit.patch
> @@ -0,0 +1,26 @@
> [...]
> ++++ ./ci/build/build-vscode.sh
> +@@ -45,14 +45,12 @@
> +   # Set the commit Code will embed into the product.json.  We need to do this
> +   # since Code tries to get the commit from the `.git` directory which will fail
> +   # as it is a submodule.
> +-  export VSCODE_DISTRO_COMMIT
> +-  VSCODE_DISTRO_COMMIT=$(git rev-parse HEAD)
> ++  export VSCODE_DISTRO_COMMIT=ca182b9fb51e2b1683d6e154ba5086fc7e8c3238

replaced with dummy value instead as a value is required but it doesn't seem to matter what is put in
