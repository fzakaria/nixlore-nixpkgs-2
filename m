From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx module: fix reload on config change
Date: Mon, 03 Jan 2022 13:29:09 +0000
Message-ID: <153300.c1004092851@nixpkgs.nixlore.dev>
In-Reply-To: <153300@nixpkgs.nixlore.dev>
References: <153300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153300#issuecomment-1004092851
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to review for `restartTriggers` works. And by "review" I guess I mean dig really deep into a convoluted perl script that almost no one in this community understand...

`restartTriggers` doesn't do **anything** directly. The point of `restartTriggers` is to introduce a volatile line of text into the service unit. From there our activation script will notice that the old service and the new service aren't identical (because that one line has changed) and then restart the service.

This means your change will prevent the service from restarting when the value becomes static (`/etc/nginx/...`).

What is the issue you're running into?
