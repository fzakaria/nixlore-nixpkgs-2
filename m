From: "i-do-cpp" <i-do-cpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [nixos-container] Make nixos containers use unified cgroupsv2
Date: Fri, 04 Nov 2022 17:22:56 +0000
Message-ID: <198526.rc1014287475@nixpkgs.nixlore.dev>
In-Reply-To: <198526.patch.12508ac79a3b@nixpkgs.nixlore.dev>
References: <198526@nixpkgs.nixlore.dev> <198526.patch.12508ac79a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198526#discussion_r1014287475
X-GitHub-Login: i-do-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-unified-hierarchy.nix b/nixos/tests/containers-unified-hierarchy.nix
> @@ -0,0 +1,21 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("default.target")
> +
> +    machine.fail("echo 'systemctl status | grep cgroupsv1' | nixos-container root-login test-container")

This check can succeed for many reasons unrelated to the issue at hand
Let's be more specific:

```suggestion
    machine.succeed("echo 'stat -fc %T /sys/fs/cgroup/ | grep cgroup2fs' | nixos-container root-login test-container")
```
