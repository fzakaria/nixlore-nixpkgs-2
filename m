From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Thu, 09 Dec 2021 01:58:20 +0000
Message-ID: <146969.rc765377658@nixpkgs.nixlore.dev>
In-Reply-To: <146969.r827131007@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.r827131007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r765377658
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-apparmor.nix b/nixos/tests/podman-apparmor.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +      def su_cmd(cmd, user = "alice"):
> +          cmd = shlex.quote(cmd)
> +          return f"su {user} -l -c {cmd}"
> +
> +
> +      with subtest("Run container as root"):
> +          podman.succeed("tar cvf scratchimg.tar --files-from /dev/null && podman import scratchimg.tar scratchimg")

```suggestion
          podman.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
```
