From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 3.12.0 -> 3.13.0
Date: Wed, 27 Apr 2022 13:33:49 +0000
Message-ID: <170587.c1111010002@nixpkgs.nixlore.dev>
In-Reply-To: <170587@nixpkgs.nixlore.dev>
References: <170587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170587#issuecomment-1111010002
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about a test. The simplest thing it could do is to have a data model, such as:

```prisma
datasource db {
  provider = "sqlite"
  url = "file:test.db"
}

model A {
  id Int @id
}
```

Then we'd run `prisma db push` and if `exit 0` then a green test. If we don't want to create database files, we could just run `prisma generate` instead...
