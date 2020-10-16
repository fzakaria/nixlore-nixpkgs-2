From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.FutureAsyncAwait: init at 0.44
Date: Fri, 16 Oct 2020 09:37:49 +0000
Message-ID: <100652.r510311266@nixpkgs.nixlore.dev>
In-Reply-To: <100652@nixpkgs.nixlore.dev>
References: <100652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100652#pullrequestreview-510311266
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @zakame, welcome to the NixOS project :tada: 

To make it build on darwin, can you add the following to both derivations?

```
perlPreHook = stdenv.lib.optionalString stdenv.isDarwin "export LD=$CC";
```
