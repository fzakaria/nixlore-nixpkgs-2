From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Tue, 04 Jul 2023 05:27:19 +0000
Message-ID: <241339.rc1251499431@nixpkgs.nixlore.dev>
In-Reply-To: <241339.rc1251297217@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.rc1251297217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251499431
X-GitHub-Login: NotAShelf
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

--add-flags is to wrap the program with flags if the user so chooses to i.e
```
prettierd {
    extraFlags = [ "--flag1" "--boolflag=true" ]; # and every other flag the user wants to pass to the daemon if needed. 
}
```

Since prettierd is meant to run as a daemon, I assumed the user might want to pass those flags to a potential systemd service or a container without hassle.
