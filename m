From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 13:24:14 +0000
Message-ID: <110584.c766032157@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-766032157
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gnu parallel is licensed under [GPL 3.0](https://www.gnu.org/licenses/gpl-3.0.html). Could you please specify where exactly they are in violation of their license?

The author requires its users to cite his scientific article, or otherwise pay 10000€. This is not possible with GPL (and also violates the GNU policy, although it's a GNU project).
Yes, the author says that it's not a legal requirement (and so could be freely ignored), but this is a rather lame excuse, and the agressive wording and requiring to type 'will cite' tells something else.

> This package is used in maintainers/scripts/check-maintainer-github-handles.sh and maintainers/scripts/update-luarocks-packages. If it should be removed you would need to find alternatives.

- `check-maintainer-github-handles.sh`: should be easy to convert to moreutils parallel
   (probably `| parallel -j5 checkUser` -> `| xargs parallel -j5 checkUser --`, but this has to be verified, of course)
- `update-luarocks-packages` would be more difficult

Question: How is the 'will cite' problem solved there?

> Also nixpkgs features unfree software which users need to opt in.

Yes, but GNU parallels is effectively unfree, since its license is effectively: GPLv3 + terms which are not allowed with GPLv3.
So, it (a) either has to go to unfree or (b) has to remove the additional terms ("cite or pay").

> I would suggest you take this upstream instead of moving the discussion making to downstream packaging.

Sorry, I guess there's no way to solve this upstream. The author knows this, but ignores it and uses lame excuses.

> > In addition, there's a simpler, less buggy alternative "parallel" program in moreutils.
> According to IRC this is not a drop in replacement.

Yes, it's not a drop in replacement, but a simpler variant (which according to the UNIX philosophy only does what it says), with less features but also less bugs.
