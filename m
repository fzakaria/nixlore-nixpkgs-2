From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SQLTranslator: fix some scripts issues
Date: Tue, 03 Aug 2021 15:08:30 +0000
Message-ID: <131414.c891926262@nixpkgs.nixlore.dev>
In-Reply-To: <131414@nixpkgs.nixlore.dev>
References: <131414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131414#issuecomment-891926262
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shebangs in the scripts are set to `#!/nix/store/.....coreutils-x.xx/bin/env perl` this might be the reason why they appear to fail on perl 5.34.

Adding `patchShebangs` should resolve the problem

```
    postPatch = ''
      patchShebangs bin
    '';
```

PS: Try it without `shortenPerlshebang`, it might only be needed on Darwin.
