From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.8.1 -> 1.9.1
Date: Sun, 10 Jul 2022 19:32:03 +0000
Message-ID: <180860.c1179785150@nixpkgs.nixlore.dev>
In-Reply-To: <180860@nixpkgs.nixlore.dev>
References: <180860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180860#issuecomment-1179785150
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building feh 3.8 worked fine, but in the meanwhile the version on master was bumped to 3.9 (https://github.com/NixOS/nixpkgs/commit/7d69cd5908e92862e449b53509e0d3b9bd07b3b8) and now the tests are failing for me too.

As you have guessed, the failing tests try to load empty images and the returned error message should match a given one.

Changing the [hard coded warning](https://github.com/derf/feh/blob/master/test/feh.t#L50) in `postPatch` would solve this issue.
