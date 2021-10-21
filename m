From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "linux_testing_bcachefs: upstream tarballs rather patchsets"
Date: Thu, 21 Oct 2021 00:52:41 +0000
Message-ID: <142399.c948146355@nixpkgs.nixlore.dev>
In-Reply-To: <142399@nixpkgs.nixlore.dev>
References: <142399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142399#issuecomment-948146355
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add us to maintainers too, I was considering making a NUR repo before fully committing to maintaining the package, since I'm not hugely familiar with nixpkgs procedures.

I have this in my current config support, this ofc patches the latest 5.13 kernel:

```nix
{
argsOverride = rec {
    version = "5.13.19";

    modDirVersion = "5.13.19";

    src = oldpkgs.fetchurl {
      url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
      sha256 = "0yxbcd1k4l4cmdn0hzcck4s0yvhvq9fpwp120dv9cz4i9rrfqxz8";
    };
};
}
```
