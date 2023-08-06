From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Don't symlink bin-directory but binaries instead to avoid breaking pkgs.symlinkJoin without error-message
Date: Sun, 06 Aug 2023 21:10:41 +0000
Message-ID: <246933.c1666968640@nixpkgs.nixlore.dev>
In-Reply-To: <246933@nixpkgs.nixlore.dev>
References: <246933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246933#issuecomment-1666968640
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      package = pkgs.symlinkJoin {
        inherit (pkgs.vscodium) pname version;

        name = "vscodium";
        paths = [ pkgs.go pkgs.nil pkgs.nixfmt pkgs.vscodium ];
      };
```

Try to use this e.g. for vscode.package or as package to install - then you will end up with a folder only containing the two go-executables as the folder is symlinked and not writable. This happens without error-message/failing build.
