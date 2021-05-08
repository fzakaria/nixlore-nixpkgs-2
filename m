From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Sat, 08 May 2021 19:08:36 +0000
Message-ID: <121791.c835476204@nixpkgs.nixlore.dev>
In-Reply-To: <121791@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#issuecomment-835476204
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to add one, but was afraid of turning the sudo test into multiple tests. It can't be added to the existing one.

Well, you could create another machine with
```
nodes.strict = { ... }: {
  security.sudo.execWheelOnly = true;
};
```
and then in the script test it like `strict.succeed("...")`.
