From: "Vogtinator" <Vogtinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Thu, 20 Jul 2023 17:20:47 +0000
Message-ID: <177720.c1644304528@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1644304528
X-GitHub-Login: Vogtinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> …and as predicted, other projects making use of reproducible builds ran into the same issue: https://cordlandwehr.wordpress.com/2022/11/05/reproducible-builds-read-only-fs-and-how-a-persistent-qml-cache-then-can-ruin-your-day/

We also kind-of hit this in openSUSE once, but that was caused because `$SOURCE_DATE_EPOCH` was set incorrectly due to a bug. Other than this one time the mechanism works fine here, with reproducible builds.

I agree with Thiago that having wrong mtimes like this is broken by design, but also agree that looking just at mtime is not reliable.
