From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 05:31:30 +0000
Message-ID: <208766.c1369409104@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1369409104
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not great at following Perl code, but it looks like initialHashedPassword may override hashedPassword unconditionally when a user is first created (see code here), which is always true when users.mutableUsers = false, and root's initialHashedPassword value is defaulted to "!":

There must be more to it than this, since I'm [using](https://github.com/tejing1/nixos-config/tree/0357261dc1f99361baa065119febc293c49d8597/nixosConfigurations/tejingdesk) `mutableUsers = false` and `hashedPassword` yet my root password works fine, despite `initialHashedPassword` evaluating to `"!"`.
