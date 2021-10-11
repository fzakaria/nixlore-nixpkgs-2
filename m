From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Mon, 11 Oct 2021 21:29:09 +0000
Message-ID: <140701.c940456260@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-940456260
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `prefetch-yarn-lock` tool can now be used in update scripts to pre-calculate the FOD hash:

```
[yuka@yuyu:~/proj/nixpkgs]$ result/bin/prefetch-yarn-deps pkgs/applications/networking/instant-messengers/element/keytar/yarn.lock
1r5xmmq2xs8w4sfvfq4771m3437jbvkqg21hqys3109i33jbsac6


[yuka@yuyu:~/proj/nixpkgs]$ 
```

It also has a usage text, and a `--verbose` option.

> I really like the idea of carrying along the yarn.lock that was used to generate the FOD as passthru/metadata, I hadn't thought of that! Will implement an optional check in mkYarnPackage, that compares the lockfiles if offlineCache has a yarnLock attribute.

I thought about this again. It doesn't make any sense. The check would be useless, since the value of `offlineCache.yarnLock` would point to the new src, even when the FOD hash is outdated.

Is there any reason not to copy yarn.lock over to the FOD, and check against that when building in the proper derivation? That way we could warn the user about an outdated FOD hash that is cached locally but would not be reproducible for other users // @roberth 
![image](https://user-images.githubusercontent.com/86169957/136869925-bbf79365-b319-4691-a304-c97a4578ee24.png)
