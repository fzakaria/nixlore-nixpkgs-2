From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Sat, 30 Dec 2023 00:32:02 +0000
Message-ID: <249523.c1872405935@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1872405935
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I was able to fix my issue and I am successfully running seafile again with this pr.
It was indeed my overlay definition. I changed it like this:

```nix
  nixpkgs.overlays = [
    (self: super: {
      inherit (import pkgsReview {}) seafile-server seahub;
    })
  ];
```
