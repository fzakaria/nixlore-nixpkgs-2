From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Mon, 03 May 2021 09:42:29 +0000
Message-ID: <119029.c831147346@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-831147346
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue. Deleting `~/.cache/Nextcloud` fixed it for me. it contains files like these:

```
$ ls ~/.cache/Nextcloud/qmlcache/
01567610c4e844cecc63495b5844e454d8fc94ee.qmlc  4da21d846270ee9247c9b9821dfa3afbbbb52097.qmlc [...]
```

So likely triggering some Qt version mismatch?
