From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Tue, 16 Mar 2021 13:29:39 +0000
Message-ID: <114468.c800258506@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-800258506
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I:

* `rm -r ~/.cache/Nextcloud`
* `nixpksg-review pr --post-result 116408`
*  (this started nextcloud and opened the login page in the browser)
* logged in in the browser
* waited until the 'countdown' in the nextcloud window went all the way to 0
* something I did get a notification for a recent change
* but then the process still crashed with:

```
2021-03-16 14:27:20:144 [ fatal default ]:	ENFORCE: "allow_failure" in file /build/source/src/common/ownsql.cpp, line 265 with message: SQLITE Prepare error
Aborted (core dumped)
```

When I go to https://host/settings/admin/overview , the version is `XXX Cloud 20.0.4` (and lists Nextcloud 20.0.8 as a possible update) - apparently the name has been customized. Perhaps the customization was done in the wrong place and that have thrown off the cli?
