From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leocad: 21.03 -> 21.06 + library update + povray functionality
Date: Tue, 24 May 2022 23:15:20 +0000
Message-ID: <140814.rc881051945@nixpkgs.nixlore.dev>
In-Reply-To: <140814@nixpkgs.nixlore.dev>
References: <140814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140814#discussion_r881051945
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/6e7dd2c7-povray.patch b/pkgs/applications/graphics/leocad/6e7dd2c7-povray.patch
> @@ -0,0 +1,72 @@
> [...]
> +--- a/qt/lc_renderdialog.cpp
> ++++ b/qt/lc_renderdialog.cpp
> +@@ -184,7 +184,7 @@ void lcRenderDialog::on_RenderButton_clicked()
> + #endif
> +
> + #ifdef Q_OS_LINUX
> +-	POVRayPath = lcGetProfileString(LC_PROFILE_POVRAY_PATH);
> ++	POVRayPath = QDir::cleanPath(QLatin1String("@@NIX_POVRAY_PATH@@"));

```suggestion
+	POVRayPath = QDir::cleanPath(QLatin1String("@povray@/bin/povray"));
```
