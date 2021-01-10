From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Sun, 10 Jan 2021 17:44:58 +0000
Message-ID: <96763.c757514816@nixpkgs.nixlore.dev>
In-Reply-To: <96763@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#issuecomment-757514816
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a test to check that the `security.pki` options are working in every major browser engine.
Programs based on openssl and gnutls should already be working, nss-based browsers needs this PR.

Building this on staging would probably take days, but you can avoid the rebuilds by running it from master and using `replaceRuntimeDependencies` as follows:
```nix
{ system.replaceRuntimeDependencies =
    let 
      nss-p11kit = pkgs.nss.overrideDerivation (old: {
        postInstall = ''
          # Replace built-in trust with p11-kit connection
          ln -sf ${pkgs.p11-kit}/lib/pkcs11/p11-kit-trust.so $out/lib/libnssckbi.so
        '';
      });
    in [{ original = pkgs.nss; replacement = nss-p11kit; }];
}
```
