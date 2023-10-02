From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_selfupdate doesn't build with postgresql-16 on macos
Date: Mon, 02 Oct 2023 17:20:27 +0000
Message-ID: <257827.c1743439509@nixpkgs.nixlore.dev>
In-Reply-To: <257827@nixpkgs.nixlore.dev>
References: <257827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257827#issuecomment-1743439509
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [the discussion link](https://www.postgresql.org/message-id/flat/bcc45f78-e3c3-8fb3-7c42-5371b48b5266%40enterprisedb.com) in that pg commit message:

> Peter Eisentraut wrote:
> > Tom Lane wrote:
> >> Doesn't this amount to a fundamental ABI break for extensions?
> >> Yesterday they had to ship foo.so, today they have to ship foo.dylib.
>
> > Extensions generally only load the module files using the extension-free 
> > base name.  And if they do specify the extension, they should use the 
> > provided DLSUFFIX variable and not hardcode it.  So I don't see how this 
> > would be a problem.
>
> Hm.  Since we force people to recompile extensions for new major versions
> anyway, maybe it'd be all right.  I'm sure there is *somebody* out there
> who will have to adjust their build scripts, but it does seem like it
> shouldn't be much worse than other routine API changes.

So it seems the builds should use `DLSUFFIX`, and this should also work on previous versions, too — does this sound reasonable?
