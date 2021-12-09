From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Thu, 09 Dec 2021 01:58:23 +0000
Message-ID: <146969.rc765377679@nixpkgs.nixlore.dev>
In-Reply-To: <146969.r827131007@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.r827131007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r765377679
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-apparmor.nix b/nixos/tests/podman-apparmor.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +
> +      # create systemd session for rootless
> +      podman.succeed("loginctl enable-linger alice")
> +
> +
> +      with subtest("Run container rootless"):
> +          podman.succeed(su_cmd("tar cvf scratchimg.tar --files-from /dev/null && podman import scratchimg.tar scratchimg"))

```suggestion
          podman.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
```
