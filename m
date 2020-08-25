From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow: 1.15.2 Fix
Date: Tue, 25 Aug 2020 21:00:34 +0000
Message-ID: <96273.c680267473@nixpkgs.nixlore.dev>
In-Reply-To: <96273@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273#issuecomment-680267473
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you or anyone else needs older versions around, then you need to maintain them yourselves elsewhere.

That will likely need to be the path we go. 

One option off the top of my head would be to have a top_level attr, then apply an overlay so that there's valid python package sets for those packages:

```
  tensorflow_1.python37Packages.tensorflow
  tensorflow_2.python37Packages.tensorflow
```

however, this will likely lead to confusion as picking packages between `tensorflow_1.python37Packages` and `pkgs.python37Packages` will likely lead to runtime errors. Also, the python package set in it's current form doesn't allow for many overlays to be composed, so users wouldn't be able to apply their own overlays
