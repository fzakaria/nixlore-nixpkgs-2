From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidjson: run tests
Date: Sat, 11 Jun 2022 18:17:40 +0000
Message-ID: <177249.rc895053396@nixpkgs.nixlore.dev>
In-Reply-To: <177249.patch.11cc18cddd0a@nixpkgs.nixlore.dev>
References: <177249@nixpkgs.nixlore.dev> <177249.patch.11cc18cddd0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177249#discussion_r895053396
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-rapidjson/default.nix b/pkgs/development/python-modules/python-rapidjson/default.nix
> @@ -1,37 +1,52 @@
> [...]
> +    version = "unstable-2022-05-24";
> +    src = fetchFromGitHub {
> +      owner = "Tencent";
> +      repo = "rapidjson";
> +      rev = "232389d4f1012dddec4ef84861face2d2ba85709";
> +      hash = "sha256-RLvDcInUa8E8DRA4U/oXEE8+TZ0SDXXDU/oWvpfDWjw=";
> +    };
> +    patches = lib.tail old.patches;

This may cause issues in the future if rapidjson is changed without updating this
