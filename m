From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:26:11 +0000
Message-ID: <194345.rc986747943@nixpkgs.nixlore.dev>
In-Reply-To: <194345.r1129729099@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.r1129729099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r986747943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +      fileHash = subprocess.run(["nix-hash", "--base32", "--type", "sha256", item["path"]], capture_output=True).stdout.decode().strip()
> +      fileSize = os.path.getsize(xzFile)
> +
> +      # Rename the .nar.xz file to its own hash to match "nix copy" behavior
> +      finalXzFile = "nar/" + fileHash + ".nar.xz"
> +      os.rename(xzFile, finalXzFile)
> +
> +      with open(narInfoHash + ".narinfo", "w") as f:

Isn't there some way to get nix to create the narinfo?

AFAICT the file format isn't specified anywhere, so if it changes this won't get updated...
