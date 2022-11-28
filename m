From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: condition python2 behind new withPython argument
Date: Mon, 28 Nov 2022 11:27:36 +0000
Message-ID: <203395.c1328921740@nixpkgs.nixlore.dev>
In-Reply-To: <203395@nixpkgs.nixlore.dev>
References: <203395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203395#issuecomment-1328921740
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how important the python stuff is in gimp. The security issues in python2 will get fixed in nixpkgs (probably), so it might be OK to keep it here (by default).

I think we need to add it to the release notes for 23.05 at least.

Looking at https://bugzilla.redhat.com/show_bug.cgi?id=1737933, Python looks like necessary for a good part of the core functionality of Gimp, so yeah, disabling by default may be bad.

However, I would still go with this as-is. While I am trying to get Python 2 in a good state here in nixpkgs (see #203362 and #203428) for the use cases that I think it matters (mainly for old packages that will never be updated to work with Python 3), if we can reduce the users of Python 2, it is better.

IMO, we should work in adding Gimp 2.99.x as an option for those that want it. Gimp 2.99.x will bring both GTK3 and Python 3 support, so this would fix two of our main deprecation targets in one package. Of course, this should be done in another PR, so I am giving this one a go.
