From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_jsonschema: init at unstable-2023-07-23
Date: Wed, 02 Aug 2023 16:18:28 +0000
Message-ID: <246803.c1662519958@nixpkgs.nixlore.dev>
In-Reply-To: <246803@nixpkgs.nixlore.dev>
References: <246803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246803#issuecomment-1662519958
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've run into this, and in a private project (which is using a similar package) I've had to override cargo-pgrx and buildPgrxExtension to use various versions of some packages at the same time. It's a bit unwieldly but nothing `overrideAttrs` can't handle at the moment. (This is currently for `$WORK` so the extra effort is of course OK here.)

That said, a large part of the motivation for this is because A) I wanted to try and sort out `aarch64-darwin` issues, since otherwise it seems to work fine on Linux (I wanted help with that actually since it seems to be a strange Darwin linking issue, as always) and B) Because I think that having *any* use case of these packages is probably better than zero since otherwise the packages are effectively fully untested, which feels bad.

That said, we don't have to merge this immediately, and we don't have to add any more stuff. At least for another week or two I'm going to be actively working with pgrx related issues and maintaining this, so it's not *too* much extra work. I'd also be happy to rip it out, but I understand not everyone likes that.

Let's sit and think for a little while. I'll follow up again on this when I've got some thoughts.
