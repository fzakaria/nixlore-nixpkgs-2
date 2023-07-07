From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cryptography: 40.0.1 -> 41.0.1
Date: Fri, 07 Jul 2023 15:46:57 +0000
Message-ID: <238965.c1625607967@nixpkgs.nixlore.dev>
In-Reply-To: <238965@nixpkgs.nixlore.dev>
References: <238965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238965#issuecomment-1625607967
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now used this to build/test/package a recent version of Tahoe-LAFS against pyOpenSSL 23.2.0 (which requires cryptography >=41, <42).  I encountered one new test failure in Twisted (https://github.com/twisted/twisted/issues/11892) which I ended up patching in a skip for (it looks like a test bug to me, but it's also not entirely trivial to make sense of) and I had to upgrade service-identity to 23.1.0 to address an x509 parsing test failure that _looks_ related to cryptography to me.  With Twisted and service-identity thus adjusted, I had success with the cryptography in this PR on Python 3.8, Python 3.9, and Python 3.10.
