From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.10.5 -> 2.10.9
Date: Mon, 18 Jan 2021 16:43:58 +0000
Message-ID: <109782.c762361953@nixpkgs.nixlore.dev>
In-Reply-To: <109782@nixpkgs.nixlore.dev>
References: <109782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109782#issuecomment-762361953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
#### v2.10.9 - Fix build

Now that `jwalk` was released in v0.6 with v0.5.2 yanked, `cargo install` will use the previous
version v0.5.1 which does not fit the latest `dua` anymore.

This is now fixed and hopefully permanently so thanks to using `jwalk` v0.6.

#### v2.10.8 - Fix build

A breaking change in jwalk can cause builds to fail. This prevents the issue from spreading at least
with dua-cli.

#### v2.10.7 - Better performance on Apple Silicon (M1)

The IO subsystem on Apple Silicon is different and won't scale nicely just by using all amount of available cores. Instead it seems best to only
use as many threads as performance cores are present on the system - otherwise the performance might actually get worse while using more power.

On all other systems, the default number of threads did not change.

**Please note that for optimial performance** one would need an arm build on MacOS, currently provided is only intel builds.

#### v2.10.6 - Fix `dua -h` usage string
```
