From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 27 Sep 2022 23:42:23 +0000
Message-ID: <177720.c1260185617@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1260185617
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasp I gave your patch a try but could not get it to work. It applies with a minor tweak but the qmlcache does not seem to get invalidated properly. I recompile software with changed .qml files and am unable to see that change reflected until I delete the cache directory. There's still some possibility I'm overriding wrong. Just wanted to confirm it wasn't ready.

But I did confirm that `SOURCE_DATE_EPOCH` is respected by Qt and stored in the QRC files. I changed the .qml files and `SOURCE_DATE_EPOCH` and those changes are reflected immediately next time the app starts. I believe there is a build hook which can automatically set the SOURCE_DATE_EPOCH according to the source code's timestamp instead of to a fixed value. Maybe it would be worth doing this as a stopgap as this should resolve the problem for users the majority of the time.

I still disagree with upstream's Qt insistence on time as the way of invalidating the cache, but I recognize they are under different constraints. I welcome input from the Nixpkgs Qt maintainers.
