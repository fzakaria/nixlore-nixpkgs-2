From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd-tod: fix build
Date: Mon, 11 Jul 2022 13:45:13 +0000
Message-ID: <180253.rc917951672@nixpkgs.nixlore.dev>
In-Reply-To: <180253.rc916901873@nixpkgs.nixlore.dev>
References: <180253@nixpkgs.nixlore.dev> <180253.rc916901873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180253#discussion_r917951672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
> @@ -18,4 +19,29 @@
> [...]
> +        name = "build-Do-not-use-positional-arguments-in-i18n.merge_file";
> +        url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/50943b1bd4f18d103c35233f0446ce7a31d1817e.patch";
> +        sha256 = "sha256-ANkAq6fr0VRjkS0ckvf/ddVB2mH4b2uJRTI4H8vPPes=";
> +      })
> +    ];
> +
> +    postPatch = ''
> +      ${postPatch}

It is safe to assume that postPatch will keep the final new line.

> I don't know, but I didn't remove it.

Then we should add one to keep meta in good shape. Or maybe we could inherit it?
