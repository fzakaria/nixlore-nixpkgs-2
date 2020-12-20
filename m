From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] qutebrowser: 1.13.1 -> 1.14.1
Date: Sun, 20 Dec 2020 01:12:56 +0000
Message-ID: <107232.c748548134@nixpkgs.nixlore.dev>
In-Reply-To: <107232@nixpkgs.nixlore.dev>
References: <107232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107232#issuecomment-748548134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually the web browsers need to be updated in the stable branch for security reasons. Old versions of firefox or chromium rarely receive security updates and backporting everything would be a huge pain. With qutebrowser the main browser engine is in the qt5.qtwebengine and not in the qutebrowser package itself, which means that - if the qutebrowser version in stable is compatible with the latest qtwebengine version - this old qutebrowser release can still get security updates for the browser engine.
But actually this rarely happens for qutebrowser specifically, so I would advise against using qutebrowser as an everyday browser on NixOS stable because of the security situation.

But all this is just my view on things, I don't think there is an official guideline for backporting things, other than this sentence from the nixpkgs manual:

> Add a reason for the backport by using git cherry-pick -xe <original commit> instead when it is not obvious from the original commit message. It is not needed when it’s a minor version update that includes security and bug fixes but don’t add new features or when the commit fixes an otherwise broken package.

Since none of these things (minor release with security fixes or previously broken package) are the case here, I would expect some explanation about why it should be updated.

After all, what is the difference between stable and unstable/master when we update everything in stable?
