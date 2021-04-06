From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Tue, 06 Apr 2021 01:30:42 +0000
Message-ID: <117217.rc607427618@nixpkgs.nixlore.dev>
In-Reply-To: <117217.rc607420406@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.rc607420406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r607427618
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sshfs-fuse/default.nix b/pkgs/tools/filesystems/sshfs-fuse/default.nix
> @@ -1,52 +1,30 @@
> [...]
> +};
> +in if stdenv.isDarwin then
> +  mkSSHFS {
> +    version = "2.10"; # macFUSE isn't yet compatible with libfuse 3.x
> +    sha256 = "1dmw4kx6vyawcywiv8drrajnam0m29mxfswcp4209qafzx3mjlp1";
> +    patches = [
> +      # remove reference to fuse_darwin.h which doens't exist on recent macFUSE
> +      ./fix-fuse-darwin-h.patch

I separated the commits because sshfs on Darwin is currently stuck on 2.10, which is almost 4 years old. I thought it'd be better if we attempt to have common patches after macFUSE gains support for libfuse 3.x.

Ideally, this patch should be upstreamed, but I haven't created a PR because the latest sshfs isn't going to build against macFUSE anyways.
