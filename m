From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 07 Sep 2023 08:15:54 +0000
Message-ID: <225513.c1709684045@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1709684045
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was actually only a single version, `0.3.4`, of `GLMakie`, that fails due to a missing revision in the repo. `NDTensors` has a number of failures also.

I improved `registry2nix` to work when only some versions fail and updated the registry. Now there is more descriptive failure info: https://github.com/codedownio/General/blob/master/failures.yml

The `TempestSDR` example works now! Modulo GTK's DISPLAY issue discussed above, which prevents you from precompiling in the Nix build. So I did:

```
nix run --impure --expr 'with import ./. {}; ((julia.withPackages.override { precompile = false; }) ["TempestSDR"])'
```

I still got an error when doing `using TempestSDR`, but it might be due to not having a suitable OpenGL card. Want to see if it works for you @mayl?
