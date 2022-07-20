From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 20 Jul 2022 10:00:54 +0000
Message-ID: <171577.c1190078102@nixpkgs.nixlore.dev>
In-Reply-To: <171577@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#issuecomment-1190078102
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] but the `playwright` CLI tried to download browser binaries and run them which doesn't work on NixOS

@ckiee This is how I'm currently doing it:

```nix
{
  playwright-browsers = runCommand "playwright-browsers" {
    outputHashMode = "recursive";
    outputHashAlgo = "sha256";
    outputHash = {
      x86_64-linux = "sha256-N7kFqB0qvG1g08OP9EestNC6h1f7ICPAj8GK3pQs2FA=";
      x86_64-darwin = "sha256-/4kPKyK5rrMywWwi8owDfK43wtp3FnfdurdRODmDGfA=";
    }.${stdenv.hostPlatform.system} or (throw "Unsupported system");
  } ''
    export PLAYWRIGHT_BROWSERS_PATH=$out
    ${python.pkgs.playwright}/bin/playwright install
  '';
}
```

Here, `python` is python310 with an override for the Playwright package from this PR. Use it by setting the `PLAYWRIGHT_BROWSERS_PATH` environment variable to the above derivation.
