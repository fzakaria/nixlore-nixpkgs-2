From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Thu, 26 Nov 2020 14:32:47 +0000
Message-ID: <104159.c734330677@nixpkgs.nixlore.dev>
In-Reply-To: <104159@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#issuecomment-734330677
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now things that depends on the json extension is failing, because it's built in and therefore doesn't exist as a separate extension.

Example in couchbase we have this:
```nix
{
  internalDeps = [ php.extensions.json ];
}
```

Thinking we could do something like:
```nix
{
  internalDeps = [] ++ lib.optionals (lib.versionOlder php.version "8.0") [ php.extensions.json ];
}
```

In places where we use `php.extensions.json`.
