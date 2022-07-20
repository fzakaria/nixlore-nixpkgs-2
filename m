From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load client config from /etc, not the nix store
Date: Wed, 20 Jul 2022 12:32:34 +0000
Message-ID: <182080.c1190229268@nixpkgs.nixlore.dev>
In-Reply-To: <182080@nixpkgs.nixlore.dev>
References: <182080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182080#issuecomment-1190229268
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I did run `nixpkgs-review`. It spent ~24 hours trying to build 2058 packages, of which 1331 succeeded, 44 failed, and 683 skipped. I don't think there's much value in pasting the full results here.

I quickly skimmed the failures and they all look like unrelated pre-existing breakages. I was a little concerned about `_389-ds-base` which failed with:

```
/nix/store/ld11fgq92p6bci267ywy55j9825sbi66-binutils-2.38/bin/ld: cannot find -lldap_r: No such file or directory
```

but that problem reproduces on the `master` branch too.
