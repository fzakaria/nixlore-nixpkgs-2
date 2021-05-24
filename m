From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Mon, 24 May 2021 13:27:51 +0000
Message-ID: <120344.c847042441@nixpkgs.nixlore.dev>
In-Reply-To: <120344@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#issuecomment-847042441
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my setup because I was assuming the location of jellyfin-web was inside the jellyfin package. However I am fine with that. I just needed to make a small change to my config and the result is cleaner.

```patch
 location /web/ {
-	alias ${pkgs.jellyfin}/opt/jellyfin/jellyfin-web/;
+	alias ${pkgs.jellyfin-web}/share/jellyfin-web/;
```
