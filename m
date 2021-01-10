From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Sun, 10 Jan 2021 14:56:10 +0000
Message-ID: <108948.c757489762@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#issuecomment-757489762
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this change the same as adding following configuration? (unless `swap` partition is in a different device)
```
fileSystems."swap".options = [ "discard" ];
boot.initrd.luks.devices."cryptroot".allowDiscards = true;
```

If `TRIM` support is not properly implemented by an SSD vendor, there is a risk of data loss. There should be a
warning if this PR is merged. Also enabling `TRIM` on an encrypted area is a potential security concern.
This has been explained here very well: http://asalor.blogspot.com/2011/08/trim-dm-crypt-problems.html.
