From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xd: init at 0.4.0
Date: Mon, 10 May 2021 16:42:13 +0000
Message-ID: <122454.rc629511927@nixpkgs.nixlore.dev>
In-Reply-To: <122454@nixpkgs.nixlore.dev>
References: <122454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122454#discussion_r629511927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/xd/get-sha256.sh b/pkgs/applications/networking/p2p/xd/get-sha256.sh
> @@ -0,0 +1,25 @@
> [...]
> +gpg --keyserver hkps://keyserver.ubuntu.com --recv-keys 67EF6BA68E7B0B0D6EB4F7D4F357B3B42F6F9B05 2> /dev/null
> +
> +echo "Verifying latest release"
> +git verify-tag ${latest}
> +
> +echo "tag: ${latest}"
> +# The prefix option is necessary because GitHub prefixes the archive contents in this format
> +echo "sha256: $(git archive --format tar.gz --prefix=XD-${latest//v}/ ${latest} | sha256sum | cut -d\  -f1)"

Please remove this and just use nix-update.
