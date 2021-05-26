From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 09:13:38 +0000
Message-ID: <124055.rc639545769@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639545769
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
> @@ -0,0 +1,68 @@
> [...]
> +sed -i "$dir/default.nix" -e '/^  mixDeps =/,+3{;s/sha256 = "\(.*\)"/sha256 = "'"$mix_hash"'"/}'
> +
> +tmp_setup_dir="$(mktemp -d)"
> +trap "rm -rf $tmp_setup_dir" EXIT
> +
> +cp -r $tarball_path/* $tmp_setup_dir/
> +cp -r "$(nix-build -A plausible.mixDeps)" "$tmp_setup_dir/deps"
> +chmod -R a+rwx "$tmp_setup_dir"

```suggestion
chmod -R u+rwX "$tmp_setup_dir"
```
or does anything actually need to be accessible by the user and do any of the files need to be made executable?
