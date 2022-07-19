From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi-protect-backup: init at 0.7.1
Date: Tue, 19 Jul 2022 22:47:01 +0000
Message-ID: <181921.rc925014874@nixpkgs.nixlore.dev>
In-Reply-To: <181921.patch.73ad01f7d37b@nixpkgs.nixlore.dev>
References: <181921@nixpkgs.nixlore.dev> <181921.patch.73ad01f7d37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181921#discussion_r925014874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/unifi-protect-backup/default.nix b/pkgs/applications/backup/unifi-protect-backup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  preBuild = ''
> +    sed -i 's_click = "8.0.1"_click = "^8"_' pyproject.toml
> +    sed -i 's_pyunifiprotect = .*_pyunifiprotect = "*"_' pyproject.toml
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry

```suggestion
    poetry-core
```

or else you're including the whole cli and package management shebang instead of just the builder.
