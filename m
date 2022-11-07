From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Mon, 07 Nov 2022 15:55:30 +0000
Message-ID: <199504.c1305818429@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1305818429
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a hobbyist, I'd expect this specific conflict to be resolved automatically by default, and let advanced users use `mkForce` if they find a reason to (maybe emitting a warning in case of conflict).
I *guess* taking the maximum should be done by changing `boot.kernel.sysctl` to be something like this:
```nix
boot.kernel.sysctl = mkOption {
  type = types.submodule {
    freeformType = types.attrsOf sysctlOption;

    options."net.core.rmem_max" = mkOption {
      type = types.ints.unsigned // { merge = <custom merge taking the maximum>; };
    };

  };
  default = {};
};
```
