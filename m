From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permission denied on mastodon tootctl
Date: Tue, 28 Sep 2021 12:48:28 +0000
Message-ID: <139722.c929177194@nixpkgs.nixlore.dev>
In-Reply-To: <139722@nixpkgs.nixlore.dev>
References: <139722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139722#issuecomment-929177194
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pkgs.mastodon.overrideAttrs (oldAttrs: rec {
      postPatch = ''
        substituteInPlace config/boot.rb --replace "load_path_cache:      true," "load_path_cache:      false," \
          --replace "autoload_paths_cache: true," "autoload_paths_cache: false,"
      '';
    })
```
This works around the issue.
