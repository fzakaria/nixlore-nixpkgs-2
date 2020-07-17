From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 17 Jul 2020 08:22:59 +0000
Message-ID: <93327.c659954917@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-659954917
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it's just me, but I'm not sure where you aim at.  I think the intended canonical way will be [Flakes](https://github.com/NixOS/nix/pull/3573), but it was linked in the other thread already, so perhaps I'm missing something you want?  That is, apart from more standardization of attribute naming, for the relatively uncommon cases where we _do_ keep multiple versions in nixpkgs.

- - -
Generally, I believe that in practice the main work is in maintenance of those versions &ndash; ensuring that the combinations you'd like keep working together (up to exponential number), producing binaries for those combinations (machine time & space), patching important (security) bugs, etc.  I'd rather try pushing the community towards using relatively few combinations of versions and configurations, as it just appears to make life easier (through sharing that work, basically).

For instance, what do you do **after** you find your desired version in some older nixpkgs commit?  I believe typically you don't really want to just use the older nixpkgs version.  If that was OK, why would any distro bother with stable releases?  (And I omit the complication of having _more_ of such dependencies.)  I expect you typically want something like forward-porting that version to current nixpkgs stable branch (or master) &ndash; which might just work trivially or it might require further changes.
