From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Thu, 21 Apr 2022 23:12:56 +0000
Message-ID: <169613.rc855656111@nixpkgs.nixlore.dev>
In-Reply-To: <169613.patch.3284f4fa1959@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev> <169613.patch.3284f4fa1959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#discussion_r855656111
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-oomd.nix b/nixos/tests/systemd-oomd.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  testScript = ''
> +    # Start the system
> +    machine.wait_for_unit("multi-user.target")
> +    machine.succeed("oomctl")
> +
> +    # Bring the system into memory pressure
> +    machine.succeed("echo 0 > /proc/sys/vm/panic_on_oom")  # allow OOMing

We should expand that comment, and explain we only workaround `test-instrumentation.nix` here which normally explicitly sets that sysctl during VM tests to 2.

Regular systems don't need this sysctl to be set specifically.
