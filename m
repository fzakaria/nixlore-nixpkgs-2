From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Mon, 03 Aug 2020 07:04:27 +0000
Message-ID: <91986.c667845477@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-667845477
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix should be rather straightforward:

1. Remove the `fallocate` branch.
2. Find out how to detect files with holes in them.
3. Add that as another condition that will trigger `dd` when not fulfilled.
4. Test it thoroughly.
