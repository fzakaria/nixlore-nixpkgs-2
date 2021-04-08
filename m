From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Thu, 08 Apr 2021 11:16:25 +0000
Message-ID: <117217.rc609585324@nixpkgs.nixlore.dev>
In-Reply-To: <117217.rc607420406@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.rc607420406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r609585324
X-GitHub-Login: SuperSandro2000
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

I didn't even see that the version is different. Then it is fine for me.
