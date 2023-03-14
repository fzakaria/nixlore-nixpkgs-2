From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Tue, 14 Mar 2023 14:37:05 +0000
Message-ID: <210452.c1468219873@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1468219873
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I'm just doing this wrong, but `openssl_legacy`, as-written in `top-level`, performs an override on `openssl` to apply the patch. As such setting for `~/.config/nixpkgs/config.nix`,

```nix
{
  packageOverrides = pkgs: rec {
    openssl = pkgs.openssl_legacy;
  };
}
```

fails due to infinite recursion. Should we instead have `openssl_legacy` as a package definition output to enable this use case, or am I approaching this in the wrong manner (should I be trying to overlay, define my own, write some kind of `legacyOpenSSL` option into the Nixpkgs config system)?
