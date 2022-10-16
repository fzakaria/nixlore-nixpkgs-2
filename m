From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Sun, 16 Oct 2022 16:21:43 +0000
Message-ID: <177720.c1280001962@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1280001962
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that build hook always runs. But in most cases (e.g. using `fetchFromGitHub`) the files are stored with a time of 1 so that hook doesn't do anything. I did some further perusing of Qt's source code and it looks like `SOURCE_DATE_EPOCH` is treated as a `QDateTime` so the idea of setting it to a hash or something and not a real time scares me slightly.

It does look like patching out the disk cache is quite simple and safe though. That seems like a good temporary fix until we can settle on a better cache key. Or determine that the performance loss is low enough to not be concerned with.
