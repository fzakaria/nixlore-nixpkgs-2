From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: z80: add cross-compile support
Date: Thu, 29 Oct 2020 15:24:31 +0000
Message-ID: <101993.c718827099@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993#issuecomment-718827099
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to get infinite loop error;
```nix
  z88dk = wrapCC {
    cc = z88dk-unwrapped;
    extraBuildCommands = ''
      wrap zcc $wrapper $ccPath/zcc
      export named_cc=zcc
    '';
  };

  z88dk-unwrapped = callPackage ../development/compilers/z88dk { };
```
