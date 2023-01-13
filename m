From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Fri, 13 Jan 2023 23:23:10 +0000
Message-ID: <210324.c1382580081@nixpkgs.nixlore.dev>
In-Reply-To: <210324@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#issuecomment-1382580081
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect result: my Darwin bug is fixed between Zig commits [4e2a960b](https://github.com/ziglang/zig/commit/4e2a960b523070c7f8fddf0ea9b6e2a94e31dafe) (broken) and [20d86d9c](https://github.com/ziglang/zig/commit/20d86d9c63476b6312b87dc5b0e4aa4822eb7717) (working). Commits between fail because the stage1 compiler was ripped out. I don't know how to bisect further. I suspect further bisecting won't help, but maybe @andrewrk can figure out the issue.

```
# FAILS
rev = "4e2a960b523070c7f8fddf0ea9b6e2a94e31dafe";
hash = "sha256-1SpS0crLc1OuH+BP6EFWrfCWUapreAJU3fq8vO9HGBQ";

# WORKS
rev = "20d86d9c63476b6312b87dc5b0e4aa4822eb7717";
hash = "sha256-ZYdL9wPX1odppnkuOQHGacm5Z2JKfErbRSmc04WDF+Y";
```
