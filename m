From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Thu, 05 Jan 2023 13:49:41 +0000
Message-ID: <208103.rc1062493060@nixpkgs.nixlore.dev>
In-Reply-To: <208103.rc1059689655@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev> <208103.rc1059689655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#discussion_r1062493060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -89,7 +107,7 @@ in
>        substituteInPlace src/nvim/version.c --replace NVIM_VERSION_CFLAGS "";
>      '';
>      # check that the above patching actually works
> -    disallowedReferences = [ stdenv.cc ];
> +    disallowedReferences = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;

> I'd argue in some cases (like here) repeating the same boolean logic in multiple places is bad coding style

then it should rather be moved to a common variable in a let in
