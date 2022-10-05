From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 05 Oct 2022 01:35:08 +0000
Message-ID: <194345.rc987459548@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc986747943@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc986747943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r987459548
X-GitHub-Login: thomasjm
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

Not that I'm aware of, but I'd love to find one. It seems pretty ad-hoc, look at this CGI script in `nix-binary-cache`: https://github.com/NixOS/nixpkgs/blob/728ebb50a898afaa56c286b2b06ff93932ca9ea5/pkgs/servers/http/nix-binary-cache/nix-binary-cache.cgi.in#L63
