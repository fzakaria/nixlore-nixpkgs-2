From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 27 Jun 2025 08:15:57 +0000
Message-ID: <259641.c3012142279@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3012142279
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Someone address a solution to this issue "add language settings unavailable" here [lilyinstarlight/nixos-cosmic#566 (comment)](https://github.com/lilyinstarlight/nixos-cosmic/issues/566#issuecomment-3008076200) . I didn't test it yet (not sure how) but I think I better share it here.
> 
> I tried to add this but it doesn't build :
> 
> ```
> nixpkgs.overlays = [ ( final: prev:
>   prev.cosmic-settings.overrideAttrs (oldAttrs: rec {
>     src = prev.fetchFromGitHub {
> ...
> I get errors.

The fix has been merged in the upstream `locales-rs` and should be available in the next release of Cosmic.
If you still wish to test it before the next release, you can:

1. Take the above mentioned overlay and replace the hash values with empty strings: `hash = "";`
2. Run `nix build` , wait for it to fail, and apply the new hash value from the error output, e.g.: `got:    sha256-zTUv/duWE6HYraK9874u1xd8TA7POKim0RCzaLtryLk=`
3. Perform step 2 twice, as both hash values must be replaced.

Like @thefossguy mentioned, this should **not** be done in nixpkgs, only in your local config if you need this functionality urgently before the next release.
