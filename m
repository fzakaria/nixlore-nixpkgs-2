From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Find a way to reference NixOS options in CommonMark
Date: Tue, 22 Jun 2021 17:01:49 +0000
Message-ID: <127813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127813
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #127134 the release-notes of older NixOS releases were migrated to Markdown as part of [RFC0072](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md). As we realized in a brief [conversation after the merge](https://github.com/NixOS/nixpkgs/pull/127134#discussion_r656341823), the CommonMark approach appears to have the downside that you can't really link NixOS options in codeblocks.

For instance, in DocBook one would do something like `<programlisting>{ <xref linkend="opt-services.fooo.enable" /> = true; }</programlisting>` and the option would be a link that "guides" the reader to the documentation of the option itself (where relevant things such as the type or further information in the option's description can be found).

Personally I really liked that and would be very upset to see that go as this is (well, for me at least - can't speak for anyone else) more intuitive than having to search for an option I just read about in the manual.

Unless there's a way to either implement this somehow trivially in CommonMark (or - well - file a patch there) I can currently think of two other options:

* As @blaggacao has pointed out correctly, this is pretty inconsistently used across the codebase, so perhaps I'm the only one who cares. If that's the case, we may want to leave it as-is.
* As @ryantm suggested, we could also automatically add links to the options used in a code-snippet (IIUC).

Apart from the folks I CCed above, I'd also like to ping @mboes who authored RFC72 and perhaps has an opinions (or some insights) on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127813
