From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.certifi: add support for system-wide cacert
Date: Wed, 12 Apr 2023 08:45:21 +0000
Message-ID: <225294.c1504894535@nixpkgs.nixlore.dev>
In-Reply-To: <225294@nixpkgs.nixlore.dev>
References: <225294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225294#issuecomment-1504894535
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador out of curiosity did you run into any specific issues that prompted this change? 

Yes, I couldn't connect to my jellyfin server (which uses a self-signed certificate), even though the root certificate is added to NixOS and system executables (like curl) do not complain. When I looked at the code I noticed the difference between the main `certifi` package and kodis `certifi` package. Since the change to the original package made sense to me (like use the NixOS own `cacert` store), I proposed this PR. Theoretically, using the `NIX_SSL_CERT_FILE` one could build a custom package including the own certificate. 

> And I notice that the "tested executables" box wasn't checked. Has this been tested to run properly?

Yes, I did run it on my own installation of kodi on NixOS. It runs without issues, although the original issue wasn't resolved for me. I had to apply the following patch to use the NixOS certificate store:
```
diff --git a/pkgs/applications/video/kodi/addons/certifi/default.nix b/pkgs/applications/video/kodi/addons/certifi/default.nix
index 319dde666d1..5d43402f997 100644
--- a/pkgs/applications/video/kodi/addons/certifi/default.nix
+++ b/pkgs/applications/video/kodi/addons/certifi/default.nix
@@ -17,7 +17,7 @@ buildKodiAddon rec {
   postPatch = ''
     # Use our system-wide ca-bundle instead of the bundled one
     rm -v "lib/certifi/cacert.pem"
-    ln -svf /etc/ssl/certs/ca-bundle.crt "lib/certifi/cacert.pem"
+    ln -snvf "${cacert}/etc/ssl/certs/ca-bundle.crt" "lib/certifi/cacert.pem"
   '';

   propagatedNativeBuildInputs = [
```

I'm uncertain whether the Nix community would profit from my custom patch above, which is why I didn't include it here.
