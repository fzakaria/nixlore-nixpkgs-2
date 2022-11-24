From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Thu, 24 Nov 2022 16:43:05 +0000
Message-ID: <202692.rc1031699533@nixpkgs.nixlore.dev>
In-Reply-To: <202692.rc1031683762@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.rc1031683762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1031699533
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    wrapGAppsHook4
> +  ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +
> +  buildInputs = [

It does use gdk-pixbuf but it doesn't seem to support gif and webp yet so I think I can save that for another time

https://gitlab.gnome.org/BrainBlasted/loupe/-/issues/27

---

My main outstanding question is about `./result/share/dbus-1/services/org.gnome.Loupe.service` & `loupe --gapplication-service`
