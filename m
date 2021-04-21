From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Wed, 21 Apr 2021 14:10:24 +0000
Message-ID: <119816.c824092590@nixpkgs.nixlore.dev>
In-Reply-To: <119816@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#issuecomment-824092590
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the recently added dependencies optional in this PR because they're tools that would usually be installed by users themselves on a per-need basis. Considering that nnn can pick these up from `PATH`, I believe dropping them is preferable if we're to remove the package option.

For reference, here's how other notable package managers choose to handle dependencies for nnn:

* [Debian](https://packages.debian.org/sid/misc/nnn) lists some of the tools as "suggestions"
* [Fedora](https://src.fedoraproject.org/rpms/nnn/blob/rawhide/f/nnn.spec) and [Homebrew](https://github.com/Homebrew/homebrew-core/blob/master/Formula/nnn.rb) depends on none
* [Arch](https://archlinux.org/packages/community/x86_64/nnn/) lists some of the tools as "optional"
