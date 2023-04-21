From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Fri, 21 Apr 2023 22:55:06 +0000
Message-ID: <227442.c1518406167@nixpkgs.nixlore.dev>
In-Reply-To: <227442@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#issuecomment-1518406167
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. I've ended up with `,`-concatenated usernames, which .. well, doesn't work as you can imagine. So having these settings be (correctly) mergeable would be benefical and what users would expect, anyway, IHMO.

`listsAsDuplicateKeys = true` should work well for these keys, according to the `sshd_config(5)` man page ("This keyword may appear multiple times in sshd_config with each instance appending to the list."). Didn't know of this option until now.

If that would be the preferred way (and doesn't break anything else), I will take a look at it. At least in this case there should be no inconsistencies - as these directives are processed in a fixed order anyway ("The allow/deny users directives are processed in the following order: DenyUsers, AllowUsers.", from the man page again).

Thanks for having a look (and answering my question)! 

Edit: Reading the openssh source code, for the above four directives the value indeed gets appended if it appears multiple time ([see here](https://github.com/openssh/openssh-portable/blob/ac383f3a5c6f529a2e8a5bc44af79a08c7da294e/servconf.c#L1848)), but not for e.g. the `Macs` directive ([see here](https://github.com/openssh/openssh-portable/blob/ac383f3a5c6f529a2e8a5bc44af79a08c7da294e/servconf.c#L1902)), where it simply skips any further values.
