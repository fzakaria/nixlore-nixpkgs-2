From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Mon, 14 Aug 2023 16:48:16 +0000
Message-ID: <228504.c1677693692@nixpkgs.nixlore.dev>
In-Reply-To: <228504@nixpkgs.nixlore.dev>
References: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504#issuecomment-1677693692
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde How would one do this? I only have the following overlay currently defined:

```
  nixpkgs.config = {
    packageOverrides = pkgs: with pkgs; {
      unstable = import nixos-unstable {
        config = config.nixpkgs.config;
      };
    };
  };
```

And:

```
pkgs.unstable.gnomeExtensions.extension-list
```

But this still results in the same error I originally reported with no compiled schema file that I can see. How should I overlay the whole `gnomeExtensions` attribute?
