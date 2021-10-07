From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help updating bluejeans-gui
Date: Thu, 07 Oct 2021 08:55:06 +0000
Message-ID: <140843.c937590578@nixpkgs.nixlore.dev>
In-Reply-To: <140843@nixpkgs.nixlore.dev>
References: <140843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140843#issuecomment-937590578
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like this will work:
```patch
version="$(curl -Ls https://www.bluejeans.com/downloads | \
    pup 'a[href$=".rpm"] attr{href}' | \
+   # output contains app and events
+   grep "desktop-app" | \
    awk -F'[ ._ ]' '{printf $6"."$7"."$8"."$9"\n"}')"
```
