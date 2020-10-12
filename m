From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build fails, No space left on device
Date: Mon, 12 Oct 2020 09:51:06 +0000
Message-ID: <100281.c707013882@nixpkgs.nixlore.dev>
In-Reply-To: <100281@nixpkgs.nixlore.dev>
References: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-707013882
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The strange thing is that /tmp and the RAM don't seem full!

Did you try building with -K/--keep-failed?:
> Specifies that in case of a build failure, the temporary directory (usually in /tmp) in which the build takes place should not be deleted. The path of the build directory is printed as an informational message.

That could help with your investigation (e.g. for the inode case) though it's not ideal (especially with /tmp on tmpfs) as it won't help with determining the RAM usage just before the build failed.

> Maybe Chromium is a special case? How many resources does it need?

IIRC building Chromium takes around 10-12 GB of storage on the build directory (or even a bit more?). RAM usage is pretty low with few cores but I'm not sure how it scales with more cores.
