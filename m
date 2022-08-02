From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 15.2.0 -> 15.2.1
Date: Tue, 02 Aug 2022 11:22:18 +0000
Message-ID: <183282.c1202353985@nixpkgs.nixlore.dev>
In-Reply-To: <183282@nixpkgs.nixlore.dev>
References: <183282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183282#issuecomment-1202353985
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a common trap that everybody has to fall into at least once. There are two types of derivations in nix: input derivations and fixed-output derivations.

Input derivations are the most common ones where you specify all the inputs. When building, it injects all the inputs in the build sandbox, and that's the only things it will use during the build. The output hash is determined by the hash of all the inputs. If the inputs changes, you get a new hash, and it causes a rebuild.

Output derivations are used to fetch things on the Internet. That's where the user specified the expected hash (like fetchurl, fetchFromGitHub, ...). When building, there is no sandbox, and it can talk to the Internet. The output hash is determined by the hash that the user specified. After the build it will check that the output hash is the same as the specified one. A rebuild only happens if the passed hash changes. So passing a different URL is not causing a rebuild.

Another thing to know is that by default, Nix will query `https://cache.nixos.org/<hash>.narinfo`. If it exists, it will download the build result instead of rebuilding it. So even if you didn't build the package's old version, it might still fetch the old source from there.
