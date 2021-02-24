From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 85.0.2 -> 86.0; firefox-esr: 78.7.1esr -> 78.8.0esr; rust-cbindgen: 0.15.0 -> 0.17.0
Date: Wed, 24 Feb 2021 08:32:32 +0000
Message-ID: <114152.rc581753585@nixpkgs.nixlore.dev>
In-Reply-To: <114152.patch.059e818b2f11@nixpkgs.nixlore.dev>
References: <114152@nixpkgs.nixlore.dev> <114152.patch.059e818b2f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114152#discussion_r581753585
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/env_var_for_system_dir-ff86.patch b/pkgs/applications/networking/browsers/firefox/env_var_for_system_dir-ff86.patch
> @@ -0,0 +1,21 @@
> [...]
> + #include "nsIAppStartup.h"
> + #include "nsIFile.h"
> +@@ -305,7 +306,8 @@
> +       "/usr/lib/mozilla"_ns
> + #    endif
> +       ;
> +-  rv = NS_NewNativeLocalFile(dirname, false, getter_AddRefs(localDir));
> ++  const char* pathVar = PR_GetEnv("MOZ_SYSTEM_DIR");

Would using `getenv()` instead of `PR_GetEnv()` in the original patch work? This way there could be only one patch. From a quick glance over `nsXREDirProvider.cpp` seems to already have `getenv()` so it should work for both the ESR and regular variants of Firefox.
