From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:19:48 +0000
Message-ID: <256099.rc1334249047@nixpkgs.nixlore.dev>
In-Reply-To: <256099.patch.662a2c460d73@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev> <256099.patch.662a2c460d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334249047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
> @@ -0,0 +1,38 @@
> +{
> +    "testing": {
> +        "version": "6.6-rc1",
> +        "hash": "02zh3dnikyhhlas9xccia963d4yqmzq0m4b8s10x8mjng3na45hd"

Even though this is an internal data-structure, I don't like the naming here: `hash` expects either an SRI hash or something in the form of `<algo:base{32,64} repr>`, not a base32 sha256.

I'm fine with either solution, but please call this field `sha256` or fix the form of the value.
