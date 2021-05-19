From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add output `wheel`
Date: Wed, 19 May 2021 09:10:11 +0000
Message-ID: <122573.c843907866@nixpkgs.nixlore.dev>
In-Reply-To: <122573@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573#issuecomment-843907866
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now put the logic into `keepWheelHook`. If it is included, it will copy all .whl files either to `$wheel` or `$out/wheel`, depending on if the wheel output is defined.

I put a `keepWheel` flag in `buildPythonPackage` that adds `keepWheelHook` and the extra `wheel` output.
The flag is enabled by default.
