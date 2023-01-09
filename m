From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create-elm-app: error when trying to start development server
Date: Mon, 09 Jan 2023 08:21:02 +0000
Message-ID: <209668.c1375254133@nixpkgs.nixlore.dev>
In-Reply-To: <209668@nixpkgs.nixlore.dev>
References: <209668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209668#issuecomment-1375254133
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I think it's most likely caused by https://nodejs.org/en/blog/vulnerability/openssl-november-2022/

But I'm surprised that adding this option didn't fix the problem for you.

Maybe you would also need to cofigure openssl to support legacy provider. It seems it's this part of opessl config:

```
[provider_sect]
default = default_sect
legacy = legacy_sect

[default_sect]
activate = 1

[legacy_sect]
activate = 1
```

Lets keep this issue open as we track the workaround and upstream fix.
