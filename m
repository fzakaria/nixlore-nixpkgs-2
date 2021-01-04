From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 04 Jan 2021 14:34:12 +0000
Message-ID: <107323.c754009761@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-754009761
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the description I've read this PR seems to have the sysadmin choose between security through a mutable configuration file, warning the user the module may not work as expected, **or** a working, declarative, reproducible configuration ... where a password is stored in plain text in the nix store.

> warning the user the module may not work as expected

The only warnings are about reloading and using other contents than `configText`. Currently the module doesn't ever reload the service and if you don't use `configText`, you have an important reason not to use NixOS as "intended", presumably.

> **or** a working, declarative, reproducible configuration

This works. It's declarative. The password comes from the deployer as is usual with NixOps. Perhaps this is what makes this solution a bit limiting? Does seem reproducible to me, certainly on NixOps.

@aanderse I guess we could ask the user to write some placeholders in the config file, have a way to map those to files and substitute those before starting? I have no idea how to do achieve that before reloading though. That's important because you want to restart vault as little as possible, to avoid downtime due to unsealing.

I guess we could use the JSON format to overlay the sensitive bits from a separate file generically. I'd implement [RFC 42](https://github.com/NixOS/rfcs/blob/cde38bcf8dffdc5324c805a96395f5554ad57ee1/rfcs/0042-config-option.md)-style `settings` as well in that case.

Too bad Vault doesn't support HCL functions. https://github.com/hashicorp/vault/issues/10633 would make this a non-issue.
