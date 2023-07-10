From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Mon, 10 Jul 2023 11:01:08 +0000
Message-ID: <242091.c1628718112@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1628718112
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an echo of the resolved url immediately shows the issue:
```diff
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 459208f411c..e4bfad2e8f3 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -89,20 +89,21 @@ let
           --header 'Content-Type: application/json;charset=UTF-8' \
           --header "Referer: https://www.blackmagicdesign.com/support/download/$REFERID/Linux" \
           --header 'Accept-Encoding: gzip, deflate, br' \
           --header 'Accept-Language: en-US,en;q=0.9' \
           --header 'Authority: www.blackmagicdesign.com' \
           --header 'Cookie: _ga=GA1.2.1849503966.1518103294; _gid=GA1.2.953840595.1518103294' \
           --data-ascii "$REQJSON" \
           --compressed \
           "$SITEURL")
 
+        echo "Resolved URL: $RESOLVEURL"
         curl \
           --retry 3 --retry-delay 3 \
           --header "Host: sw.blackmagicdesign.com" \
           --header "Upgrade-Insecure-Requests: 1" \
           --header "$USERAGENT" \
           --header "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
           --header "Accept-Language: en-US,en;q=0.9" \
           --compressed \
           "$RESOLVEURL" \
           > $out
```

And the log is:
```
Resolved URL: Error: Must register to be able to perform the download
curl: (3) URL rejected: Malformed input to a URL function
```
Maybe the registration payload changed?
