From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: check for duplicate config keys
Date: Fri, 19 May 2023 09:02:14 +0000
Message-ID: <231467.c1554264448@nixpkgs.nixlore.dev>
In-Reply-To: <231467@nixpkgs.nixlore.dev>
References: <231467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231467#issuecomment-1554264448
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to take `services.sshd.settings`, generate a config from it (excluding `extraConfig`), run it through `sshd -T`, and then compare the output against the attrset. This would solve it complaining if the values are equal, and I'm *pretty* sure it's safe (I *think* none of the options that accept multiple invocations will do something different if you specify the same value twice, though I only skimmed the manpage).

edit: re-reading the manpage, it looks like `ListenAddress` and `Port` are the only options that _have_ to be specified as multiple invocations if you want multiple. Those look like they're already implemented via the `extraConfig` toward the bottom of the file, so it should be fairly easy to bang together the `sshd -T` concept; i'll give it a try.

> the current error message could be improved to explain why it's a problem to have duplicated settings (aka ssh will ignore the subsequent ones

agreed, but I'm not sure how to better word it while keeping it fairly concise
