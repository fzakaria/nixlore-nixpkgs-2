From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Tue, 07 Jul 2020 09:35:06 +0000
Message-ID: <92271.c654728245@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-654728245
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the permissions, this came up before and the problem is the syncthing home directory is created with `0700`, so even if owned by the syncthing group you can't access it (see #59988). This could be solved by a `chmod -R g=u` and an ACL rule for default file mode.
