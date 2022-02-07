From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add exe attribute to packages
Date: Mon, 07 Feb 2022 19:32:10 +0000
Message-ID: <158461.c1031840419@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461#issuecomment-1031840419
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not so much about the brevity of `exe` versus `getMainProgram`, but about the namespace of derivation attributes. Adding derived attributes like `exe` means that packages can't have their own attributes that happen to be named `exe`. It also adds an extra thunk to every package, which does eventually add up if we were to do every derived package value in the same style.
