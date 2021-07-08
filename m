From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Thu, 08 Jul 2021 15:15:51 +0000
Message-ID: <126080.rc666289351@nixpkgs.nixlore.dev>
In-Reply-To: <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r666289351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin $out/nobin
> +    # Clapper reads argv[0] and expects its to be com.github.rafostar.Clapper.
> +    # Thus, we cannot use wrapProgram: doing so would make argv[0] == .com.github.rafostar.Clapper-wrapped.
> +    makeWrapper $out/nobin/com.github.rafostar.Clapper $out/bin/com.github.rafostar.Clapper --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"

```suggestion
    makeWrapper $out/nobin/com.github.rafostar.Clapper $out/bin/com.github.rafostar.Clapper \
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
```
