From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Fri, 09 Jun 2023 07:14:36 +0000
Message-ID: <236389.rc1223932963@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1223932963
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -234,6 +234,10 @@ in
>        # This ensures that anything built on the guest isn't lost when the guest is
>        # restarted.
>        writableStoreUseTmpfs = false;
> +
> +      # Pass certificates from host to the guest otherwise we run into a bootstrapping
> +      # problem when we need custom CA certificates.

As I was reading this comment, I was asking myself what does this bootstrap problem entail and when might I run into it. If this comment is worth keeping, would it be possible to expand upon it?
