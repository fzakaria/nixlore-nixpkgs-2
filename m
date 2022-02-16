From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Wed, 16 Feb 2022 12:16:32 +0000
Message-ID: <90705.c1041429913@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-1041429913
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am worried about the possible breakage so it should probably be opt in.

What breakage are you worried about specifically? These settings may fall back to fonts unintended by the user, but when using the fallback config this would specifically apply to the replacement fonts (see e.g. [urw-fallback-generics](https://github.com/ArtifexSoftware/urw-base35-fonts/blob/master/fontconfig/urw-fallback-generics.conf)) which aren't packaged on NixOS anyway.

User config still always has priority, so the only case in which this breaks is if someone packaged and installed those non-free fonts downstream without referring to them in their font config. I think this is a very unlikely use case, and publishing that backwards incompatibility as part of the release notes seems like enough precaution; the upside will be to fix rendering for all the people who don't care to delve deeply into font configuration.
