From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: preStart fails when there are users with a space in their username
Date: Sun, 15 Nov 2020 08:09:21 +0000
Message-ID: <103831.c727532191@nixpkgs.nixlore.dev>
In-Reply-To: <103831@nixpkgs.nixlore.dev>
References: <103831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103831#issuecomment-727532191
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to create a user with a space in their username results in:

```
2020/11/15 09:08:10 main.go:111:main() [F] Failed to run app with [/nix/store/x8w3x414dc20v1m9qjnpjbsgqh0dbylq-gitea-1.12.5/bin/gitea admin create-user --username test user --password test --email foo@localhost]: CreateUser: User name is invalid [test user]: must be valid alpha or numeric or dash(-_) or dot characters
```

Maybe making the preStart more robust is still a good idea.
