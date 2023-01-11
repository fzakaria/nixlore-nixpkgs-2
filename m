From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 15:43:40 +0000
Message-ID: <210112.c1378985754@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1378985754
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the plan to turn this flag off? I am pretty sure it cannot be turned off conditionally based on architecture, as right now that copy is the one loaded dynamically by glibc at runtime for certain pthread functions. It will abort if it can't be found. The fact that it's from the wrong GCC and causes linker errors is sort of a separate issue.

But once that issue is fixed then we can just remove the `preInstall`. I don't see a situation where this flag is on in some cases and off in others.
