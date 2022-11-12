From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable `nts` flags by default
Date: Sat, 12 Nov 2022 22:16:24 +0000
Message-ID: <194172.c1312583217@nixpkgs.nixlore.dev>
In-Reply-To: <194172@nixpkgs.nixlore.dev>
References: <194172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194172#issuecomment-1312583217
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In combination with what @etu said I think we should add something to `passthru` indicating the `php` package is multithreaded. In the `httpd` module we can check `phpPackage` and add a `warnings` if this flag is present. Since none of our `php` packages are multithreaded this will be nicely backwards compatible.
