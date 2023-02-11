From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Sat, 11 Feb 2023 01:32:58 +0000
Message-ID: <199731.c1426559380@nixpkgs.nixlore.dev>
In-Reply-To: <199731@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#issuecomment-1426559380
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is nice conceptually, but:
- it uses IFD, which is unfortunate
- the `defaultConfig` logic makes it very annoying to override complex settings (in particular, `Datastore` for badgerds use) due to `recursiveUpdate`
