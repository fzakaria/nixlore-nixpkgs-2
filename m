From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.19.0 -> 0.20.0
Date: Thu, 19 Jan 2023 13:25:23 +0000
Message-ID: <210498.r1261783335@nixpkgs.nixlore.dev>
In-Reply-To: <210498@nixpkgs.nixlore.dev>
References: <210498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210498#pullrequestreview-1261783335
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Alright, leaving them sounds good. Thanks for your help!

Then concretely I propose the following `buildInputs` which should work on darwin as well:
```nix
  buildInputs = [ curl ] ++ (if stdenv.isDarwin
    then [ libiconv Security SystemConfiguration ]
    else [ openssl ]);
```
