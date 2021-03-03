From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.kamoso: init at 20.12.1
Date: Wed, 03 Mar 2021 13:53:30 +0000
Message-ID: <114969.rc586433990@nixpkgs.nixlore.dev>
In-Reply-To: <114969.patch.26eb53547b2e@nixpkgs.nixlore.dev>
References: <114969@nixpkgs.nixlore.dev> <114969.patch.26eb53547b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114969#discussion_r586433990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kamoso.nix b/pkgs/applications/kde/kamoso.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cmakeFlags = [
> +    "-DOpenGL_GL_PREFERENCE=GLVND"
> +    "-DGSTREAMER_VIDEO_INCLUDE_DIR=${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0"
> +  ];
> +
> +  qtWrapperArgs = [
> +    "--prefix GST_PLUGIN_PATH : ${lib.makeSearchPath "lib/gstreamer-1.0" gst}"
> +  ];

```suggestion
  ];
  
  meta.license = with lib.licenses; [ lgpl21 gpl3 ];
```
