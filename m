From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 21:06:22 +0000
Message-ID: <136039.c939552922@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-939552922
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay one last change so we sort by version numbers properly instead of sorting them as raw strings:

```diff
diff --git a/pkgs/servers/prowlarr/update.sh b/pkgs/servers/prowlarr/update.sh
index 9fb40da46c7..d61edda5a0a 100755
--- a/pkgs/servers/prowlarr/update.sh
+++ b/pkgs/servers/prowlarr/update.sh
@@ -30,12 +30,13 @@ currentVersion=$(cd $dirname && nix eval --raw -f ../../.. prowlarr.version)
 # N.B. Prowlarr is still in development, so
 # https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest
 # returns nothing. Once this endpoint returns something, we should use
-# it. Until then, we use jq to sort releases as strings, which is
-# error-prone, so please verify the latest version used!
+# it. Until then, we use jq to sort releases (N.B. the "sort_by(. |
+# split(".") | map(tonumber))" incantation is to sort the version
+# number properly and not as a string).
 
 # latestTag=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest | jq -r ".tag_name")
 # latestVersion="$(expr $latestTag : 'v\(.*\)')"
-latestVersion=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/git/refs/tags | jq '. | map(.ref) | sort | .[-1]' -r | sed 's|refs/tags/v||')
+latestVersion=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/git/refs/tags | jq '. | map(.ref | sub("refs/tags/v";"")) | sort_by(. | split(".") | map(tonumber)) | .[-1]' -r)
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "Prowlarr is up-to-date: ${currentVersion}"
```
