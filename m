From: "chaoky" <chaoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Sat, 08 Apr 2023 00:50:49 +0000
Message-ID: <214085.rc1161037635@nixpkgs.nixlore.dev>
In-Reply-To: <214085.rc1160966491@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev> <214085.rc1160966491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#discussion_r1161037635
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activitywatch/default.nix b/pkgs/applications/misc/activitywatch/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://github.com/ActivityWatch/activitywatch/releases/download/v${version}/activitywatch-v${version}-linux-x86_64.zip";
> +    hash = "sha256-VdnAKcLQBWBVZqRyD1xoYuAfvTeCtcFJp3/slkQ6ynk=";
> +  };
> +
> +  buildInputs = [ qt6.qtbase glib-networking ];
> +  nativeBuildInputs = [ autoPatchelfHook wrapGAppsNoGuiHook ];

activitywatch is composed of a lot of small services, the derivation proposed in the related issue is 380 lines long
