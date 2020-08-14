From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylafaxplus: 7.0.2 -> 7.0.3
Date: Fri, 14 Aug 2020 17:51:21 +0000
Message-ID: <95398.c674191047@nixpkgs.nixlore.dev>
In-Reply-To: <95398@nixpkgs.nixlore.dev>
References: <95398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95398#issuecomment-674191047
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Remarks on my tests

- Tested after rebasing it onto current `nixos-unstable` channel (`32b46dd897a`), inside a VirtualBox (x86_64), with asterisk and iaxmodem as faxmodem.
- **Sending and receiving faxes works flawless.**
- Other features (polling, pager messages, SSLFax) were not tested.


#### Remarks on the release

- According to the release notes https://hylafax.sourceforge.io/news/7.0.3.php , this version fixes two security issues: CVE-2020-15396 and CVE-2020-15397
- Both security issues concern the setup mechanism of HylaFAX (`faxsetup`, `faxaddmodem`, ..).  Due to the way the HylaFAX module of NixOS assembles the HylaFAX spooling directory, these issues do not affect NixOS.  They could, however, harm users of other distributions that use the hylafaxplus package of nixpkgs.
- For reference, this is the commit that patches both security issues: https://sourceforge.net/p/hylafax/HylaFAX+/2534/

#### Conclusion

- **I recommend merging the pull request at hand into master.**
- Due to the above considerations, I think that backporting to NixOS 20.03 is not necessary.
- Thanks to @r-ryantm for the detailed and well-arranged report in the pull request.  This really is helpful and a delight.
