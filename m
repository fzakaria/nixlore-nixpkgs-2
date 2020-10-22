From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: mkRemovedOptionModule: warning instead of error
Date: Thu, 22 Oct 2020 18:46:10 +0000
Message-ID: <101408.c714688740@nixpkgs.nixlore.dev>
In-Reply-To: <101408@nixpkgs.nixlore.dev>
References: <101408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101408#issuecomment-714688740
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works to only set options if they exist:
```nix
{ options, ... }: {
  config = optionalAttrs (options ? some.option) {
    some.option = "foo";
  };
}
```

Also related, my https://github.com/NixOS/nixpkgs/pull/97023 will allow assertions to be changed to warnings or silence them completely.
