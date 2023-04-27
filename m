From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: don't build getgo
Date: Thu, 27 Apr 2023 16:38:01 +0000
Message-ID: <226865.r1404473654@nixpkgs.nixlore.dev>
In-Reply-To: <226865@nixpkgs.nixlore.dev>
References: <226865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226865#pullrequestreview-1404473654
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't quite get, why that binary has to be nuked from `gotools` instead of resolving this issue differently.

Especially, because `snowflake` and `gotools` aren't the only packages having a binary named `server` in their path.
The collision applies to:

- `gotify-server`
- `gotools`
- `haskellPackages.servant-multipart-client`
- `pykms`
- `snowflake`

> `# getgo is an experimental go installer which adds generic named server and client binaries to $out/bin`

There is no binary named `client` in `gotools`.

Only `pykms` and `snowflake` do.
