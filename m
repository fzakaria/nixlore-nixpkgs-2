From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Thu, 27 Apr 2023 13:14:41 +0000
Message-ID: <227916.rc1179139893@nixpkgs.nixlore.dev>
In-Reply-To: <227916.rc1179055525@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.rc1179055525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1179139893
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    repo = "lldap";
> +    rev = "v${version}";
> +    hash = "sha256-FAUTykFh2eGVpx6LrCjV9xWbBPH8pCgAJv3vOXFMFZ4=";
> +  };
> +
> +  # `Cargo.lock` has git dependencies, meaning can't use `cargoHash`
> +  cargoLock = {
> +    # 0.4.3 has been tagged before the actual Cargo.lock bump, resulting in an inconsitent lock file.

I hope this is a one-off error specific to the v0.4.3 release.

According to https://repology.org/project/lldap/versions, the only other package repo packaging `lldap` is the AUR.
https://aur.archlinux.org/packages/lldap is new[^1] and needs a `Cargo.lock.patch`[^2].

Which makes sense, as the AUR doesn't need to _vendor_ the whole `Cargo.lock`.
We vendor the `Cargo.lock` only because `rustPlatform.buildRustPackage` doesn't support git dependencies with `CargoHash` yet.
I thought about using a similar patch (even when I wasn't aware that it's packaged in AUR) but opted against it, as it seems somewhat redundant and bloat-y.

But to answer your question: No, this doesn't affect only us.

I intend to wait to see if this happens again with v0.4.4.
Meaning I would like to leave it how it is for now, and raise an issue only when it's still an issue in v0.4.4 :)

Will mark this as resolved for now, but feel free to comment again to mark is as unresolved again!

[^1]: https://aur.archlinux.org/cgit/aur.git/commit/?h=lldap&id=8ff0647129f810f0aacd4ace0fc8d43b69f661d5
[^2]: https://aur.archlinux.org/cgit/aur.git/diff/Cargo.lock.patch?h=lldap&id=8ff0647129f810f0aacd4ace0fc8d43b69f661d5
