From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 28 Apr 2021 11:13:51 +0000
Message-ID: <120084.rc622074272@nixpkgs.nixlore.dev>
In-Reply-To: <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r622074272
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-ugly
> +    gst_all_1.gst-plugins-bad
> +  ] ++ lib.optionals stdenv.isDarwin [ CoreServices IOKit Security ];

```suggestion
  ] ++ (with gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-plugins-good
    gst-plugins-ugly
    gst-plugins-bad
  ]) ++ lib.optionals stdenv.isDarwin [ CoreServices IOKit Security ];
```
