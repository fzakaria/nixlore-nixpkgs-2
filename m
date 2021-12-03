From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Fri, 03 Dec 2021 21:47:24 +0000
Message-ID: <147714.c985865109@nixpkgs.nixlore.dev>
In-Reply-To: <147714@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#issuecomment-985865109
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added a test for mysql, but that seems to run through fine without chown permissions.

Aha, my setup required `@chown` because I was making it listen on a Unix socket (`extraArgs = [ "-b" "unix:%t/http.sock" ];`). I added tests for that case [here](https://github.com/zhaofengli/nixpkgs/commit/91858d2985664bad7d374c09d468257ab3cb307f). Could you cherry-pick? If you are testing on that commit, remove `@chown` from the syscall filter to make the test fail.
