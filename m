From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Fri, 22 Sep 2023 18:08:34 +0000
Message-ID: <256710.rc1334688215@nixpkgs.nixlore.dev>
In-Reply-To: <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev> <256710.patch.37eb1c902257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#discussion_r1334688215
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -306,6 +306,21 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +      {name = "fanout"; repo = "github.com/networkservicemesh/fanout"; version = "v1.9.1";}
> +    ];
> +    vendorHash = "<sha256 hash>";
> +  };
> +};
> +```
> +To get the necessary sha256 hash, set `vendorHash = "";`. The build will fail and produce your sha256 hash in the error message. You should copy that hash and use it for your `vendorHash`.
> +Please note! If you use this feature, you will not receive updates to CoreDNS when you upgrade your system. To update CoreDNS, you'll have to update `vendorHash`; for that, set `vendorHash = "";` again and follow the steps above.

Technically it's a bit more subtle than that. The newer version of `coredns` may attempt to build with the old `vendor`. It may even build successfully if nothing significant has changed. Or it may entirely fail to build. I'm not sure how much of that detail is worth putting in this note however. Just pointing it out.
