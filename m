From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: rectify meta.license
Date: Fri, 22 Jan 2021 22:36:43 +0000
Message-ID: <110539.c765725432@nixpkgs.nixlore.dev>
In-Reply-To: <110539@nixpkgs.nixlore.dev>
References: <110539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110539#issuecomment-765725432
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh... I saw your document and you do point up some interesting things. Yeah, I don't think we have a good standard nowadays to point up licenses when the package itself is a monolith that includes its own dependencies in it. Now that I think of it, some other packages probably have a similar issue, like Babashka (since we distribute the uberjar, not compile from source).

But also, IANAL, if all dependencies are compatible with the license of the project itself so the whole project ends up with the license of the most restrictive license. If some of the licenses is incompatible, well, this is a problem of the project and theoretically you can't use it in a legal way.

From the list of licenses you put:

-  Apache-2.0
-  GPL-2.0-or-later with Classpath-exception-2.0.
-  LGPL-2.1-or-later
-  LGPL-3.0-or-later
-  BSD-3-Clause
-  ISC
-  MIT
-  OFL-1.1

LGPL should be compatible with GPL, and or later should be compatible with later versions, so for the whole GPL part `gpl3Plus` probably is sufficient. BSD, ISC, MIT are all compatible with GPL too. I don't know OFL-1.1 though, but I just assume it is non-copyleft license so should be fine.

The Apache 2.0 and GPL 3.0 license seems to be compatible (https://www.apache.org/licenses/GPL-compatibility.html), but in one way only. That is, GPL 3.0. So the whole result as a whole should be also licensed as GPL 3.0 I think, and in the end I think the license is `gpl3Plus`.

But as I said, IANAL.
