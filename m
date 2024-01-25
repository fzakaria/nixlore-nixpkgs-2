From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Thu, 25 Jan 2024 22:52:55 +0000
Message-ID: <228051.c1911124731@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#issuecomment-1911124731
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Ah, nice, that works great. Thanks! I should probably note that the lazy evaluation did not help however given that *mergedValue* is exactly the same as the input I can just compare it with that to trigger full recursion, [and voila it works](https://github.com/benaryorg/nixpkgs/compare/master...73cd35ad6e08f3f4eecf99bdd81654cdcddd6edc).

@tim-tx I've added you as a co-author in the new commit, if you want to take care of the PR again you can do so using something along those lines:

```bash
git fetch https://github.com/benaryorg/nixpkgs.git global_ini_alt2 && git push
 -f origin FETCH_HEAD:pkgs_formats_init_global
```

Otherwise let me know and I'll open a new PR ;-)
