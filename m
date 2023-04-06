From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Thu, 06 Apr 2023 13:03:53 +0000
Message-ID: <221862.rc1159770694@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1159763433@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1159763433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1159770694
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/update.mjs b/pkgs/applications/editors/pulsar/update.mjs
> @@ -0,0 +1,90 @@
> [...]
> +    // 0000000000000000000000000000000000000000000000000000000000000000 targetFile
> +
> +    let targetHash = hashFileContent.
> +        split('\n').
> +        filter((line) => line.endsWith(targetFile))[0].
> +        split(' ')[0];
> +
> +    return exec(`nix --experimental-features nix-command hash to-sri --type sha256 "${targetHash}"`). // Convert the hash to SRI format

Oh yes. Somehow I couldn't make this work beforehand when basing myself on `nix-prefetch-url`. It's fixed now, thanks :)
