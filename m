From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Wed, 08 Mar 2023 20:28:59 +0000
Message-ID: <219954.c1460836268@nixpkgs.nixlore.dev>
In-Reply-To: <219954@nixpkgs.nixlore.dev>
References: <219954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954#issuecomment-1460836268
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the cause: it seems like darwin systems are using fetchzip instead of fetchurl, the sha256 output is based on the unpacked file content instead of the zip file's sha256.

Try:

```
$ nix-prefetch-url --unpack https://github.com/ppy/osu/releases/download/2023.305.0/osu.app.Intel.zip
path is '/nix/store/8z4as2llcwzm9gzyrga1andynkw5q0gb-osu.app.Intel.zip'
0ir68bkc7m17yvqgl9s67s9bcpm1b7w23yk6d31jr5f9ih23rghj
```

I think there is a way to do the same with the new CLI without needing to convert the hash from the old CLI first, but I forgot.
