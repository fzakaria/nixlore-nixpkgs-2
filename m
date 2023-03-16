From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 16 Mar 2023 10:48:39 +0000
Message-ID: <221229.c1471718020@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1471718020
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the review and stats pages are blank

Found it! I was missing applying this patch: https://github.com/ankitects/anki/blob/2.1.60/ts/patches/protobufjs%2B7.2.1.patch

I missed that they had a [`postinstall`](https://github.com/ankitects/anki/blob/76d8807315fcc2675e7fa44d9ddf3d4608efc487/package.json#L62) in their package.json which handles that, and I had `--ignore-scripts` on our invocation.

After fixing that, it all seems to work!
