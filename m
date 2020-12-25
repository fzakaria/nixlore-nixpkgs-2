From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/fetchFromGitHub:_fix_error_where_specifyi?= =?utf-8?q?ng_leaveDotFile_causes=E2=80=A6?=
Date: Fri, 25 Dec 2020 09:27:34 +0000
Message-ID: <107564.c751219142@nixpkgs.nixlore.dev>
In-Reply-To: <107564@nixpkgs.nixlore.dev>
References: <107564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107564#issuecomment-751219142
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! It seems we have attempted to fix the same problem independently of each other: #107322

I think you need to pass through `deepClone` as well and treat `leaveDotGit` specially as:

* `deepClone` defaults to `false`
* `leaveDotGit` defaults to `deepClone`

<https://github.com/NixOS/nixpkgs/blob/351f3c043d80009569d646a332025f7870b11cf3/pkgs/build-support/fetchgit/default.nix#L15-L16>

With your solution the following snippet would result in `leaveDotGit = false` although it should default to `deepClone` which is `true` in this case:
```nix
fetchFromGitHub {
  # …
  fetchSubModules = true;
  deepClone = true;
}
```
