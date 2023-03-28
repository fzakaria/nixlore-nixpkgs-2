From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-early-access: fix build error due to warning as errors
Date: Tue, 28 Mar 2023 19:52:41 +0000
Message-ID: <220931.r1361810244@nixpkgs.nixlore.dev>
In-Reply-To: <220931@nixpkgs.nixlore.dev>
References: <220931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220931#pullrequestreview-1361810244
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This appears to break yuzu-mainline. Maybe you can just do a hook like this instead?

```nix
postPatch = ''
  sed -i '/-Werror/d' src/common/CMakeLists.txt
'';
```
