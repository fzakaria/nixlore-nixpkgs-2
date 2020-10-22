From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 22 Oct 2020 13:33:26 +0000
Message-ID: <101367.c714497285@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-714497285
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think nixpkgs should point flakes users to `--impure` as this breaks caching. It is convenient for sure, but it isn't a proper solution.

Instead you may consider defining a flake that is nixpkgs which is configured to allow unfree packages. This isn't ideal, but well, there is a good reason why `nixUnstable` is in fact unstable :).

```nix
{
  inputs.nixpkgs.url = "https://nixos.org/channels/nixos-20.09/nixexprs.tar.xz";
  outputs = { self, nixpkgs }: {
    defaultPackage.x86_64-linux = import nixpkgs {
      system = "x86_64-linux";
      config.allowUnfree = true;
    };
  };
}
```

It's also possible to avoid flakes entirely which avoids the issue.
