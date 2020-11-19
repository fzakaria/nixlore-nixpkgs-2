From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 23:30:06 +0000
Message-ID: <104094.rc527273004@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.90d5bdb12fc4@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.90d5bdb12fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r527273004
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

Can we keep the explicit `--runtime=crun`/ `Run container rootless with crun`  please?
