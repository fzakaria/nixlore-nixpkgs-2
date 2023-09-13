From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Wed, 13 Sep 2023 04:43:40 +0000
Message-ID: <254658.c1716936157@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1716936157
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly when I do that no file is copied. I would expect at least something to be copied or an error be thrown if the file is not found :thinking: 

```nix
  gems = pkgs.bundlerEnv {
    name = "gems";
    inherit ruby;
    gemfile = ./Gemfile;
    lockfile = ./Gemfile.lock;
    gemset = ./gemset.nix;
    extraConfigPaths = [ "${./.}/.ruby-version" ];
  };
```

````
[nix-shell:~/src/nixpkgs-181693]$ head $(which rackup) | grep 'BUNDLE_GEMFILE'
ENV["BUNDLE_GEMFILE"] = "/nix/store/zmwjf7yjdjfvv6z446173lfkhk1j2z7f-gemfile-and-lockfile/Gemfile"

[nix-shell:~/src/nixpkgs-181693]$ ls /nix/store/zmwjf7yjdjfvv6z446173lfkhk1j2z7f-gemfile-and-lockfile/
Gemfile  Gemfile.lock
```
