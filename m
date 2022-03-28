From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoipupdate.conf derivation is rebuilt every system deployment even when unchanged
Date: Mon, 28 Mar 2022 15:58:10 +0000
Message-ID: <164886.c1080828731@nixpkgs.nixlore.dev>
In-Reply-To: <164886@nixpkgs.nixlore.dev>
References: <164886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164886#issuecomment-1080828731
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly sure what causes this, but your example configuration does look a bit suspect:

- `builtins.toString ../secrets/maxmind/license_key.txt` should just result in a string with the full path to the file, not a nix store path
  - It looks as if the path resolved is relative to a source folder in the nix store
- You likely don't want to use `builtins.toString` here at all
  - it resolves path on the host you deploy _from_, but you want to refer to the path on the host you deploy _to_
  - you should use `deployment.keys` to copy secrets over to the deployment target when using NixOps
