From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2020-06-23 -> 2020-07-28
Date: Mon, 03 Aug 2020 21:12:44 +0000
Message-ID: <93945.c668244478@nixpkgs.nixlore.dev>
In-Reply-To: <93945@nixpkgs.nixlore.dev>
References: <93945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93945#issuecomment-668244478
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash is it possible that this is related to the `NoCheckSigs`-argument in the old behavior? If I understand this correctly, you could check if adding a single path like this to the store might fix the issue:

```
destStore->addToStore(info, from, NoRepair, NoCheckSigs);
```

For further reference you may want to look at the "old" behavior: https://github.com/NixOS/nix/blob/699fc89b394ef5347ff0508abe389e77a7cde09e/src/libstore/export-import.cc#L91

If this fixes your issue, please file a PR against NixOS/hydra (I'd also apply this as `patch` here if needed).
