From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epilys-bb: init at unstable-2020-12-04
Date: Sun, 04 Jun 2023 11:54:06 +0000
Message-ID: <235799.rc1216610667@nixpkgs.nixlore.dev>
In-Reply-To: <235799.rc1216013309@nixpkgs.nixlore.dev>
References: <235799@nixpkgs.nixlore.dev> <235799.rc1216013309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235799#discussion_r1216610667
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/epilys-bb/default.nix b/pkgs/tools/system/epilys-bb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoHash = "sha256-lVxdTv5H0AGpLZFi1z5XNIjKbMYhp5k3ipw54YCw62s=";
> +
> +  meta = with lib; {
> +    description = "clean simple fast process viewer";
> +    homepage = "https://nessuent.xyz/bb.html";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ cafkafk ];
> +  };

> I'm unsure if/how I should test that this works on `aarch64-linux`?

I've already tested `aarch64-linux` when I wrote that patch :^)

But you can see that ofborg, our CI, was able to built it on `aarch64-linux` as well this time:
https://github.com/NixOS/nixpkgs/pull/235799/checks?check_run_id=13985255641
(or the full logs on https://logs.ofborg.org/?key=nixos/nixpkgs.235799&attempt_id=342f93a6-fa74-442a-9e20-7093e0596b37)

Oh and there is also the `pkgsCross` entrypoint in nixpkgs, which does not require any additional setup on your side and should just work™

```bash
# in your nixpkgs git clone
nix-build -A pkgsCross.aarch64-multiplatform.epilys-bb
```
