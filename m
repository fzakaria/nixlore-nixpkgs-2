From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq.src can't be built on darwin (UTF-8 file names?)
Date: Sat, 04 Jun 2022 11:44:11 +0000
Message-ID: <176225.c1146593722@nixpkgs.nixlore.dev>
In-Reply-To: <176225@nixpkgs.nixlore.dev>
References: <176225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146593722
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with fetching the tarball on macOS was discovered in #138274, and we believe this is a fetchzip bug on macOS. However, until now, it wasn't an actual issue for users because macOS users would use the fixed-output derivation downloaded on Linux and cached by Hydras (see [this comment](https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-933322839)). Now, it seems like Hydras caches failures as well (it's a new thing, isn't it? Or we were just lucky previously that the Linux fetching would have happened before the macOS one?) and that because of this, a failure to download the source on Darwin is affecting everyone!

I don't really have any solution to propose except:
- as a workaround is it possible to remove the cached failure and retrigger the build on Linux?
- fetchzip needs to be fixed to handle UTF-8 file names properly.

Even if Coq was modified to not include these file names in its source archive anymore, this wouldn't resolve the issue with already released versions.

One last workaround idea to the fetchzip issue would be to make the fixed-output derivation not the direct result of fetching the tarball, but something that would fetch it and fix the divergent paths (e.g., by removing the corresponding tests). But I wouldn't even know how to implement this.
