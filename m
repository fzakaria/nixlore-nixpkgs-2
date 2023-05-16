From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] script-directory: init at 1.1.0
Date: Tue, 16 May 2023 20:40:19 +0000
Message-ID: <232287.c1550330640@nixpkgs.nixlore.dev>
In-Reply-To: <232287@nixpkgs.nixlore.dev>
References: <232287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232287#issuecomment-1550330640
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant outside this package, so you could add something like this to your `environment.systemPackages`:

```nix
runCommand "sdir" { } ''
  mkdir -p $out/bin
  ln -s ${lib.getExe script-directory} $out/bin/sdir
''
```

so you would be able to install and use both `sd` (as is) and `script-directory` (as `sdir`)
