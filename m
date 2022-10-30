From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Sun, 30 Oct 2022 10:34:44 +0000
Message-ID: <194345.rc1008829600@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc986746531@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc986746531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1008829600
X-GitHub-Login: roberth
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

What's "EBEB"?

Needlessly calling Nix inside a derivation can be a beginner mistake, sure, but that's not the case here.
`nix-store --dump` does very little and what it does is perfectly fine conceptually.
