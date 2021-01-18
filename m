From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Mon, 18 Jan 2021 12:18:22 +0000
Message-ID: <95874.rc559527115@nixpkgs.nixlore.dev>
In-Reply-To: <95874.patch.f08e7f3a9585@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev> <95874.patch.f08e7f3a9585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#discussion_r559527115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sommelier/default.nix b/pkgs/tools/wayland/sommelier/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    url = "https://chromium.googlesource.com/chromiumos/platform2";
> +    inherit rev;
> +    sha256 = "rl1O/8YggO5UIKKASiZjtH18QGjza8ea3VGE4Hnefug=";
> +  };
> +  setSourceRoot="sourceRoot=$(echo platform2-*/vm_tools/sommelier)";
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja ]
> +    ++ stdenv.lib.optional buildDocs scdoc;

```suggestion
    ++ lib.optional buildDocs scdoc;
```
