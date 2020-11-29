From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Sun, 29 Nov 2020 09:28:33 +0000
Message-ID: <89433.rc532181523@nixpkgs.nixlore.dev>
In-Reply-To: <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev> <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#discussion_r532181523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/rbenv/default.nix b/pkgs/development/ruby-modules/rbenv/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postPatch = ''
> +     patchShebangs src/configure
> +     cd src
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv libexec completions $out

I don't think the completions are copied to the right directory.
if you add `installShellFiles` to `nativeBuildInputs` than you can do:

```
installShellCompletion completions/rbenv.{bash,zsh}
```

and it does the right thing (tm)
