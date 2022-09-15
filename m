From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immudb: init at 1.3.2
Date: Thu, 15 Sep 2022 02:49:48 +0000
Message-ID: <190109.rc971472130@nixpkgs.nixlore.dev>
In-Reply-To: <190109.patch.984aa72e0fa3@nixpkgs.nixlore.dev>
References: <190109@nixpkgs.nixlore.dev> <190109.patch.984aa72e0fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190109#discussion_r971472130
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/immudb/default.nix b/pkgs/servers/nosql/immudb/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      mkdir -p share/completions
> +      for executable in immudb immuclient immuadmin; do
> +          for shell in bash fish zsh; do
> +            $out/bin/$executable completion $shell > share/completions/$executable.$shell
> +            installShellCompletion share/completions/$executable.$shell
> +          done
> +        done
> +    '';

Indent the code:

```suggestion
  postInstall = ''
    mkdir -p share/completions
    for executable in immudb immuclient immuadmin; do
      for shell in bash fish zsh; do
        $out/bin/$executable completion $shell > share/completions/$executable.$shell
        installShellCompletion share/completions/$executable.$shell
      done
    done
  '';
```
