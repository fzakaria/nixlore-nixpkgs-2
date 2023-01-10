From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Tue, 10 Jan 2023 10:04:01 +0000
Message-ID: <157070.c1377009014@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1377009014
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I don't see it here, I'll mention that I've been using

```nix
boot.supportedFilesystems = mkOption {
  apply = subtractLists [ "reiserfs" "xfs" "cifs" "f2fs" ];
};
```

for ages to work around this issue. Of course, this is nothing more than a work-around, and `supportedFilesystems` is a clear example of an option that would benefit from the suggested "set of strings" type. Such a type could even accept lists as inputs to make the transition smoother, converting them with `l: genAttrs l (_: true)`.

---------

I don't think it's reasonable to expect to be able to use the module system to apply arbitrary patches (in the sense of git) to modules, and I'm inclined to put "changes to scripts" in that category. Note that the [`lazy-trees`](https://github.com/NixOS/nix/pull/6530) branch of Nix is exciting in this regard since it allows [applying patches](https://github.com/NixOS/nix/pull/6530/commits/4b313ceb9ea94d5b6e37c70f3e6130db0eedab0a) to flake inputs.
