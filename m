From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Wed, 23 Dec 2020 18:57:52 +0000
Message-ID: <107302.rc548141761@nixpkgs.nixlore.dev>
In-Reply-To: <107302.patch.deb0d298a255@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev> <107302.patch.deb0d298a255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#discussion_r548141761
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -222,5 +227,6 @@ rec {
>      containerdSha256 = "1isi1wgq61b4l0lxy1d8n6dnmcb8s5ihn2yqjb6525y3dj5c5i1j";
>      tiniRev = "fec3683b971d9c3ef73f284f176672c44b448662"; # v0.18.0
>      tiniSha256 = "1h20i3wwlbd8x4jr2gz68hgklh0lb0jj7y5xk1wvr8y58fip1rdn";
> +    buildxSupport = buildxSupport;

This causes infinite recursion when `buildxSupport` is not supplied, seems like the following works:

```
inherit buildxSupport;
```
