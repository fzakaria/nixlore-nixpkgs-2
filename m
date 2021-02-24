From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 85.0.2 -> 86.0; firefox-esr: 78.7.1esr -> 78.8.0esr; rust-cbindgen: 0.15.0 -> 0.17.0
Date: Wed, 24 Feb 2021 10:45:45 +0000
Message-ID: <114152.rc581852942@nixpkgs.nixlore.dev>
In-Reply-To: <114152.rc581753585@nixpkgs.nixlore.dev>
References: <114152@nixpkgs.nixlore.dev> <114152.rc581753585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114152#discussion_r581852942
X-GitHub-Login: mweinelt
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

Possibly, but the price of updating firefox is already high enough that I opt for convenience in this case. FWIW: I tried applying getenv over PR_GetEnv but the patch wouldn't immediately apply on FF78, so I scrapped the idea.
