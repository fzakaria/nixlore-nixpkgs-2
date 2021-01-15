From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP_INI_SCAN_DIR env variable ignored by php binary
Date: Fri, 15 Jan 2021 13:45:25 +0000
Message-ID: <109383.c760950385@nixpkgs.nixlore.dev>
In-Reply-To: <109383@nixpkgs.nixlore.dev>
References: <109383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109383#issuecomment-760950385
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of projects maintain their own php.ini and symfony tool use them both for cli and web/fpm without any additional setup and cost.

This claim seems interesting to me, I have, probably never seen a project provide a php.ini. And I've  been working professionally with PHP for about 10 years. And from what I can recall I haven't ever seen this before. Even working with symfony components along that way. So maybe some does, but I wouldn't say that "most projects does".

> I didn't know that PHP_INI_SCAN_DIR can have multiple directories, but if that's the case, prefixing it in `makeWrapper` is fine.

I wasn't aware of this either, but from reading the documentation again: https://www.php.net/manual/en/configuration.file.php#configuration.file.scan

It's kinda clear that it allows the variable to be `:` separated as any other `PATH` like variable.

I'm fine with introducing the possibility for such impurity just for flexibility for usages such as @dxops
