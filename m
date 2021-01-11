From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sqlite needs sqlite_unlock_notify tag to prevent deadlock
Date: Mon, 11 Jan 2021 08:34:14 +0000
Message-ID: <109004.c757718748@nixpkgs.nixlore.dev>
In-Reply-To: <109004@nixpkgs.nixlore.dev>
References: <109004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109004#issuecomment-757718748
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone needs a quick fix in ``configuration.nix``:

```
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
    gitea = super.gitea.overrideAttrs(oa: {
      preBuild = let tagsString = "pam sqlite sqlite_unlock_notify"; in ''
        export buildFlagsArray=(
          -tags="${tagsString}"
          -ldflags='-X "main.Version=${oa.version}" -X "main.Tags=${tagsString}"'
        )
      '';
    });
  };
```
