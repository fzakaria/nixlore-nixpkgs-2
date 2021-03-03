From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.kamoso: init at 20.12.1
Date: Wed, 03 Mar 2021 14:58:24 +0000
Message-ID: <114969.rc586487193@nixpkgs.nixlore.dev>
In-Reply-To: <114969.rc586434399@nixpkgs.nixlore.dev>
References: <114969@nixpkgs.nixlore.dev> <114969.rc586434399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114969#discussion_r586487193
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kamoso.nix b/pkgs/applications/kde/kamoso.nix
> @@ -0,0 +1,40 @@
> [...]
> +, pcre
> +}:
> +
> +let
> +  gst = with gst_all_1; [ gstreamer gst-libav gst-plugins-base gst-plugins-good gst-plugins-bad ];
> +
> +in
> +mkDerivation {

We need `gst` for the wrapper, so this won't fly.
