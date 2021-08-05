From: "superwhiskers" <superwhiskers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (luksroot.nix) Provide a way to override the passphrase prompt
Date: Thu, 05 Aug 2021 02:18:10 +0000
Message-ID: <132669.c893111017@nixpkgs.nixlore.dev>
In-Reply-To: <132669@nixpkgs.nixlore.dev>
References: <132669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132669#issuecomment-893111017
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[this is probably what you're looking for](https://nixos.org/manual/nixos/unstable/index.html#sec-replace-modules)

the gist of it is that you disable the existing module like this
```nix
{
  disabledModules = [ "system/boot/luksroot.nix" ];
}
```
and then test out your changes by importing the replacement module as you would any other system configuration module (with the `imports` attribute)
