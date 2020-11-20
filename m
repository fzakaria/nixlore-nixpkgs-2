From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Fri, 20 Nov 2020 11:29:39 +0000
Message-ID: <104094.rc527630122@nixpkgs.nixlore.dev>
In-Reply-To: <104094.rc527273004@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.rc527273004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r527630122
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
> @@ -53,22 +53,11 @@ import ./make-test-python.nix (
> [...]
> -          podman.succeed(su_cmd("podman rm sleeping"))
> -
> -      with subtest("Run container rootless with crun"):
> -          podman.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
> -          podman.succeed(
> -              su_cmd(
> -                  "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
> +                  "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"

> I don't think our test should suddenly fail if podmans runc backend starts working in rootless scenarios again.
> 
> I'm fine adding a test for the default backend in as-root scenarios, but made the rootless runc subtest a comment, which we can re-add once it gets implemented.

All of these packages have `passthru.tests` so the failure will be noticed when it does start working.

Can you move the default tests after the explict runtime tests please? If it does fail because of a runtime problem having it fail on the explict test would be clearer.
