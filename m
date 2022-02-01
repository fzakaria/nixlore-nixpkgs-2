From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: backport device discovery fix
Date: Tue, 01 Feb 2022 18:49:41 +0000
Message-ID: <152227.c1027174006@nixpkgs.nixlore.dev>
In-Reply-To: <152227@nixpkgs.nixlore.dev>
References: <152227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152227#issuecomment-1027174006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about applying the previous patch first?

```nix
    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/679
    (fetchpatch {
      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/41677a526b83bb2493087af1d93b50c297cf97cd.patch";
      sha256 = "e5SCjRREIQ2Y1/SK8ywW/Q+ejxuWkJ7eMR4M0/wQCFs=";
    })
    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/1189
    (fetchpatch {
      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/1912bcbcc42e8ee2c4948511619219f5722631d2.patch";
      stripLen = 3;
      extraPrefix = "";
      sha256 = "a1EcW0phtXjjoC4PaHGrNB9+SVHSTq8bdQbpyspp/zM=";
    })
```
