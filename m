From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Mon, 23 May 2022 22:48:36 +0000
Message-ID: <170641.c1135210067@nixpkgs.nixlore.dev>
In-Reply-To: <170641@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#issuecomment-1135210067
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, that previous PR did not work on darwin either, it had a line `platforms = platforms.linux;`

This was mostly because I simply couldn't test if it works on macOS (I opened the prev. PR).

But since it's written in go, it should in theory also work on macOS aswell. Go usually creates single binary files with all dependencies inside. If there are no fancy c-bindings or other stuff involved (and I guess that would make packaging harder than just using `buildGoModule`) then it might not work on other platforms.

I don't know how the policy for the `platforms` property is. Do we set it to only the platforms we *know* it is working on or do we just set it to all except the ones we know it does not work on?
