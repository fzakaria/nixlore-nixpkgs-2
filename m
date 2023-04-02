From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sun, 02 Apr 2023 13:09:45 +0000
Message-ID: <221862.rc1155309128@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1155215370@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1155215370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1155309128
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/update.mjs b/pkgs/applications/editors/pulsar/update.mjs
> @@ -0,0 +1,84 @@
> [...]
> +    return exec(`nix-prefetch-url --unpack ${url}`). // --unpack is needed to get the hash of the decompressed tarball
> +        then(({ stdout, _ }) => stdout.trim()). // stdout is the hash of the decompressed tarball
> +        then((stdout) => exec(`nix --experimental-features nix-command hash to-sri --type sha256 "${stdout}"`)). // Convert the hash to SRI format
> +        then(({ stdout, _ }) => stdout.trim()) // stdout is the SRI hash
> +}
> +
> +async function getSha256Sums(newVersion) {
> +    // Upstream provides a file with the hashes of the files, but it's not in the SRI format, and it refers to the compressed tarball

tar.gz and such is already handeled by the existing unpackphase afaik. zip requirest unzip in nativebuildinputs
