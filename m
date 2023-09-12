From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop last decade's aliases
Date: Tue, 12 Sep 2023 12:04:56 +0000
Message-ID: <254418.c1715596712@nixpkgs.nixlore.dev>
In-Reply-To: <254418@nixpkgs.nixlore.dev>
References: <254418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254418#issuecomment-1715596712
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bit annoying for people still using the aliases, but especially pkgconfig should really go. It sometimes still causes eval issues because locally it seems to be fine. But then ofborg disapproves.

Oh, that's a good point: I hadn't realized `aliases.nix` does not add deprecation warnings automatically, even though its contents are “deprecated aliases - for backward compatibility.” (quoting the comment at the top)

I'll make a follow-up PR to automatically add such warnings, but I think this should go as-is: as you mentioned, the mismatch between what builds locally and what's allowed in nixpkgs is problematic.
