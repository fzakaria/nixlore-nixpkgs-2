From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.kamoso: init at 20.12.1
Date: Wed, 03 Mar 2021 13:54:20 +0000
Message-ID: <114969.rc586434608@nixpkgs.nixlore.dev>
In-Reply-To: <114969.patch.26eb53547b2e@nixpkgs.nixlore.dev>
References: <114969@nixpkgs.nixlore.dev> <114969.patch.26eb53547b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114969#discussion_r586434608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kamoso.nix b/pkgs/applications/kde/kamoso.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +in
> +mkDerivation {
> +  pname = "kamoso";
> +  meta.license = with lib.licenses; [ lgpl21 gpl3 ];
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapQtAppsHook ];
> +  buildInputs = [ pcre ] ++ gst;
> +  propagatedBuildInputs = [

```suggestion
  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapQtAppsHook ];

  buildInputs = [ pcre ]
    ++ (with gst_all_1; [ gstreamer gst-libav gst-plugins-base gst-plugins-good gst-plugins-bad ]);

  propagatedBuildInputs = [
```
