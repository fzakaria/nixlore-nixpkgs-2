From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huggle: init at 3.4.10
Date: Sat, 15 Oct 2022 14:17:13 +0000
Message-ID: <194946.rc996312393@nixpkgs.nixlore.dev>
In-Reply-To: <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
References: <194946@nixpkgs.nixlore.dev> <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194946#discussion_r996312393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huggle/01-extensions.patch b/pkgs/applications/misc/huggle/01-extensions.patch
> @@ -0,0 +1,112 @@
> [...]
> +--- a/src/huggle_core/definitions_prod.hpp
> ++++ b/src/huggle_core/definitions_prod.hpp
> +@@ -216,7 +216,7 @@ namespace std { typedef decltype(nullptr) nullptr_t; }
> +     #define HUGGLE_GLOBAL_EXTENSION_PATH            QCoreApplication::applicationDirPath() + "/extensions"
> + #elif defined __linux__
> +     #define HUGGLE_UPDATER_PLATFORM_TYPE            "linux"
> +-    #define HUGGLE_GLOBAL_EXTENSION_PATH            "/usr/local/share/huggle/extensions"
> ++    #define HUGGLE_GLOBAL_EXTENSION_PATH            "@out@/extensions"

Is it a thing that you can install more extensions afterwards? This would break with this
