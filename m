From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 03 Sep 2020 12:54:12 +0000
Message-ID: <91121.c686468953@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-686468953
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to see all the work here get put into NixOS
> 
> I did get a failure when running the tests:
> ...

Damn, I am really confused as to how this is still happening. I am explicitly waiting for new worker processes to be started which should have the new certs loaded.

It's worth noting that this is really only a testing problem, in a production environment there's normally no concern around a ~100ms difference between when certs are reported as "validated" and them actually being used by the web server. I'm tempted to just add some sleep at this point, as I can't think of another point for a race condition.
