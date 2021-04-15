From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Thu, 15 Apr 2021 09:32:42 +0000
Message-ID: <119376.c820279986@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-820279986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @The-Compiler! I think we found a nice solution which will work on any OS.

I pushed a commit which, at the moment, adds the following to the wrapper (obtained from `lib.getVersion qtwebengine`):
```
export QUTE_QTWEBENGINE_VERSION_OVERRIDE='5.15.3-a059e74'
```
It seems like qutebrowser's version parser has no problems with the commit hash after the version.
