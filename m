From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Blackmagic Mini Panel hardware support not working
Date: Wed, 06 Apr 2022 09:13:31 +0000
Message-ID: <167389.c1090040997@nixpkgs.nixlore.dev>
In-Reply-To: <167389@nixpkgs.nixlore.dev>
References: <167389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167389#issuecomment-1090040997
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found it mentioned in a couple spots that look relevant

```
# Install panel API library
--
154 | create_directory ${DEB_DIR}/usr/lib/ | 154 | create_directory ${DEB_DIR}/usr/#LIBDIR#/
155 | extract_tgz ${UNPACK_DIR}/share/panels/dvpanel-framework-linux-x86_64.tgz ${DEB_DIR}/usr/lib/ libDaVinciPanelAPI.so | 155 | extract_tgz ${UNPACK_DIR}/share/panels/dvpanel-framework-linux-x86_64.tgz ${DEB_DIR}/usr/#LIBDIR#/ libDaVinciPanelAPI.so
```
https://bugs.gentoo.org/attachment.cgi?id=765724&action=diff#makeresolvedeb_1.5.1_multi.sh_sec1
(not sure where this `makeresolvedeb_1.5.1_multi.sh` file actually lives though)

Also mention of it here
https://gist.github.com/Ashark/a194db36c8acd53f3cff496b617628fb
