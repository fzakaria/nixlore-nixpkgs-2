From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 16:43:53 +0000
Message-ID: <99345.c714620038@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-714620038
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `staging`, the builds fail due to dependency `ghostscript` failing:

```
./base/fapi_ft.c:1909:1: error: control reaches end of non-void function [-Werror=return-type]
 1909 | }
      | ^
cc1: some warnings being treated as errors
```

I have a branch [`gstreamer-1.18.0-nonstaging`](https://github.com/nh2/nixpkgs/tree/gstreamer-1.18.0-nonstaging) that one can use to test non-staging.

> > Sounds like pitivi needs `strictDeps = false;`. I thought I already added that woman_shrugging
>
>  I also just figured that out, doing it in PR #101398 (and I rebased this PR on top of that commit).

With these fixes, pitivi starts fine on the new gstreamer.
