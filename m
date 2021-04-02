From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taskell: jailbreak and dontCheck
Date: Fri, 02 Apr 2021 15:15:40 +0000
Message-ID: <118331.c812573518@nixpkgs.nixlore.dev>
In-Reply-To: <118331@nixpkgs.nixlore.dev>
References: <118331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118331#issuecomment-812573518
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing this up! I've checked locally and the `dontCheck` isn't actually necessary because the test suite succeeds.

Can you please also do the following fixups additionally:

* Remove `taskell` from the `broken-packages` list in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`. Otherwise the package will remain marked as broken.
* Remove the `dontCheck`: Doesn't seem to be necessary and we try to run test suites if possible.
* Add a short comment above the override describing why it was introduced and link a GitHub issue for taskell where the issue with the version bounds is described (if there is none it'd be great if you could open one). This helps to check when the override can be removed again!
