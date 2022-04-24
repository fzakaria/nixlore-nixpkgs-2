From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 24 Apr 2022 15:41:25 +0000
Message-ID: <155851.c1107865891@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107865891
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Thanks, I should read the source. I'm just thinking how to get rid of the current mess needed to handle duplicate .asd files. If ASDF could do that, I thought that maybe something like a map of system names -> asd files would be more readable.

The real issue, that won't be handled _just_ by search changes, and which is the real issue in the discussion you link:

We can change _which_ .asd files get loaded, but once an .asd file get loaded, _all_ systems from the file are going to get loaded from this file. And this is probably hard to work around.

I guess we could try to do something rather silly, like mangling the unwanted system definition names in the .asd files…
