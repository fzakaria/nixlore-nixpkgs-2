From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Wed, 16 Nov 2022 11:59:12 +0000
Message-ID: <201345.c1316890569@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#issuecomment-1316890569
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, maybe i should even remove the `ble-attach` at the end. This firstly gives users the option to opt out of blesh, and secondly, I have some commands with output in my personal `~/.bashrc`. Since global bashrc is sourced first, attaching blesh before everything is output, results in a somewhat buggy shell startup: It first prints my prompt, a blank line, then on a new line my prompt, then (starting on the same line) my `~/.bashrc` output, and then once again a prompt. I assume this would be solved by adding ble-attach on the end of my bleshrc.

Also, with using blesh like this, my PS1 customizations in `~/.bashrc` aren't respected.
