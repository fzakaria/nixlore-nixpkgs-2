From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.34.2 -> 0.34.3
Date: Tue, 11 Jan 2022 12:10:30 +0000
Message-ID: <154309.c1009904306@nixpkgs.nixlore.dev>
In-Reply-To: <154309@nixpkgs.nixlore.dev>
References: <154309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154309#issuecomment-1009904306
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to `postPatch` makes the tests pass
```
    substituteInPlace test/test-lib.sh \
      --replace '.*fingerprint: ' '.*sha1 fpr: '
```

gpgsm added both sha1 and sha2 fingerprints with different prefixes to the output of --list-key

https://github.com/notmuch/notmuch/blob/master/test/test-lib.sh#L148

Will send patch to upstream, opening separate nixpkgs PR with fix
