From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trash-cli || TypeError: '<' not supported between instances of 'NoneType' and 'datetime.datetime'
Date: Thu, 26 Jan 2023 21:24:37 +0000
Message-ID: <212817.c1405672489@nixpkgs.nixlore.dev>
In-Reply-To: <212817@nixpkgs.nixlore.dev>
References: <212817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212817#issuecomment-1405672489
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I don't think this has anything to do with the packaging in Nixpkgs and is some upstream issue. I created a above bug report in the trash-cli project and we'll see what they say.

In any case, I tried running `trash-restore` from latest Nixpkgs unstable and it seems to work for me. The

    TypeError: '<' not supported between instances of 'NoneType' and 'datetime.datetime'

error seems to me like it could be caused by a failure to parse the deletion date.

Could you try running `trash-restore --sort none` and see what it prints?
