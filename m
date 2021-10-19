From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 12:03:55 +0000
Message-ID: <142155.rc731791555@nixpkgs.nixlore.dev>
In-Reply-To: <142155.patch.890ca19818c9@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.patch.890ca19818c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731791555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/electrs/update.sh b/pkgs/applications/blockchains/electrs/update.sh
> @@ -0,0 +1,39 @@
> [...]
> +git clone --depth 1 --branch v${version} -c advice.detachedHead=false https://github.com/romanz/electrs $repo
> +
> +export GNUPGHOME=$tmpdir
> +echo
> +echo "Fetching romanz's key"
> +gpg --keyserver hkps://keys.openpgp.org --recv-keys 15c8c3574ae4f1e25f3f35c587cae5fa46917cbb 2> /dev/null
> +echo
> +echo "Verifying commit"

That echo is wrong. The command below verifies the tag, not the commit.
