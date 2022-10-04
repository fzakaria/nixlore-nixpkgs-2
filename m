From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:25:08 +0000
Message-ID: <194345.rc986746531@nixpkgs.nixlore.dev>
In-Reply-To: <194345.r1129729099@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.r1129729099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r986746531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +      return path[len(nixPrefix + "/"):]
> +
> +    for item in closures:
> +      narInfoHash = dropPrefix(item["path"]).split("-")[0]
> +
> +      xzFile = "nar/" + narInfoHash + ".nar.xz"
> +      with open(xzFile, "w") as f:
> +        subprocess.run("nix-store --dump %s | xz -c" % item["path"], stdout=f, shell=True)

Is this allowed in nixpkgs?  I know that "recursive Nix" is generally frowned upon; not sure if this counts.  It isn't EBEB though.
