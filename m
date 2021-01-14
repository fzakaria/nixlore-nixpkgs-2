From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Thu, 14 Jan 2021 12:28:41 +0000
Message-ID: <108739.c760165892@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-760165892
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Some questions:

> Unfortunately we can't easily integrate all this into the settings option directly, because we will need to distinguish between options being set and unset, and we don't want null to end up in the INI file.

Can't we use `options.redshift.<option>.isDefined` to check if it exists :thinking: ? This way we wouldn't need to add non-settings options.

> Finally, an assertion that checks ensures one of these is true:

I think this assertion seems really fair. I think (maybe I am wrong) that I can implement it without changing the current code too much. I will give a try later on.

P.S.: I think I know why I hit infinite recursion when I tried the same check before, so I think I can fix it.
