From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Calculate sha256 on the fly on dockerTools.buildLayeredImage
Date: Thu, 28 May 2020 06:04:22 +0000
Message-ID: <89075.c635124828@nixpkgs.nixlore.dev>
In-Reply-To: <89075@nixpkgs.nixlore.dev>
References: <89075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89075#issuecomment-635124828
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please hold off on merging this since there seems to be a scary non-deterministic error somewhere. On every 2-3rd try, the tests fail with an error like:

```
docker: must succeed: docker load --input='/nix/store/p968alylhi1h5friqdbq7yrjmnkhk4xh-docker-image-layered-image.tar.gz'
docker # [  222.830684] dockerd[815]: time="2020-05-28T05:14:44.245386204Z" level=info msg="Layer sha256:2d94a3328eda167fc447ab475a6989bee2a44250e62e9876457c26e7eafdc0ad cleaned up"
docker # invalid diffID for layer 0: expected "sha256:d112f136191cdb3b9c91ff638d33f0aded087d584dcec5e2af27ce12e5d71f90", got "sha256:2d94a3328eda167fc447ab475a6989bee2a44250e62e9876457c26e7eafdc0ad"
```

I couldn't figure out the reason yet, so I'd appreciate another set of eyes.
