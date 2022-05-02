From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Mon, 02 May 2022 21:43:11 +0000
Message-ID: <148539.c1115399239@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1115399239
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thank you for pointing that out, I see what you mean. I think it may be a simple host/target offset issue. Instead of `wrapCC (gccStdenv`, I think I should have used `wrapCC (targetPackages.gccStdenv`. Trying that out to see if it fixes it.

Edit: yes that seems to fix it, would you mind confirming?
