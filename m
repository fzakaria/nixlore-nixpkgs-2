From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Sun, 18 Dec 2022 13:36:09 +0000
Message-ID: <170805.c1356799897@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1356799897
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work as a workaround for the time being @wolfsprite.

```console
$ dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /tmp/pleroma-cookie
$ export RELEASE_COOKIE=/tmp/pleroma-cookie
```

then you should be able to run any `pleroma_ctl` commands needed freely, at least in that terminal window.
