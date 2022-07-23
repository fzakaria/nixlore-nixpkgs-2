From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-http-server: 0.6.1 -> 0.6.2
Date: Sat, 23 Jul 2022 18:21:19 +0000
Message-ID: <182117.r1048559267@nixpkgs.nixlore.dev>
In-Reply-To: <182117@nixpkgs.nixlore.dev>
References: <182117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182117#pullrequestreview-1048559267
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's fix Darwin support.

```diff
-  buildInputs = if stdenv.isDarwin then [ Security ] else [ openssl ];
+  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;
```
