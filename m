From: "rhogenson" <rhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris Battle.net Install fails due to `curl`.
Date: Sun, 05 Mar 2023 03:28:15 +0000
Message-ID: <214375.c1454978126@nixpkgs.nixlore.dev>
In-Reply-To: <214375@nixpkgs.nixlore.dev>
References: <214375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214375#issuecomment-1454978126
X-GitHub-Login: rhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was definitely over-complicating it before. All that's needed is to add libnghttp2 into the FHS. So lutris.override works just fine:

```
lutris.override {
  extraPkgs = pkgs: [ pkgs.libnghttp2 ];
}
```

I'll work on a pull request.
