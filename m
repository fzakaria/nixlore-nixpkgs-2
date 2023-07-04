From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Tue, 04 Jul 2023 13:29:26 +0000
Message-ID: <241339.rc1252034474@nixpkgs.nixlore.dev>
In-Reply-To: <241339.rc1251297217@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.rc1251297217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1252034474
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    yarn prepare
> +    yarn build
> +    runHook postBuild
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin" \
> +      ${lib.concatStringsSep "\n" (map (a: "--add-flags ${builtins.toJSON a}") extraFlags)}

Oh whoops, yeah, thanks.

I don't know why I tried to look in `prettierd`'s documentation for that.

Though I do feel like this isn't the right place for that.

Summoning @drupol, who reviewed the previous attempt at #231712
