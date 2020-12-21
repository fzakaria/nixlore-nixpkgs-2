From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Mon, 21 Dec 2020 22:24:40 +0000
Message-ID: <107286.c749231367@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-749231367
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the last force-push might have been a bit dicey:

Correct. I removed the `fetchurl` from the arguments by mistake.

I removed the patch from our expression although that PR was closed because upstream wrote that it was included in v5.5.0. I didn't find the cmake variables mentioned in the PR in the main `CMakeLists.txt` but I did find them here:

https://github.com/LLNL/sundials/blob/5cf0b639797d12acd26ccd8459839ac5784abe04/cmake/SundialsSetupCompilers.cmake#L43-L62

Could it be we should set `BUILD_SHARED_LIBS` on darwin?
