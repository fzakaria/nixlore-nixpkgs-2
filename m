From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enblend-enfuse: build error on staging-next
Date: Thu, 09 Dec 2021 06:23:38 +0000
Message-ID: <149763.c989552364@nixpkgs.nixlore.dev>
In-Reply-To: <149763@nixpkgs.nixlore.dev>
References: <149763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149763#issuecomment-989552364
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, looks like this is another boost issue. Should be fixed by https://github.com/NixOS/nixpkgs/pull/148668.

The default boost (i.e. unversioned attr) is being bumped from 1.69 to 1.75 on staging-next. Unfortunately this is causing a lot of confusing undeclared/undefined errors where projects haven't included what they used and their transitive includes get mucked up.

The proper upstream fix in this case would probably be to add the missing `#include <limits>`. For now I'm just sticking to pinning the boost version to get staging-next stabilized ASAP.
