From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Mon, 04 Jul 2022 16:41:58 +0000
Message-ID: <178171.rc913145187@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc913046767@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc913046767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r913145187
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -77,33 +97,69 @@ qtModule rec {
> [...]
> -    # drop UCHAR_TYPE override to fix build with system ICU
> -    (fetchpatch {
> -      url = "https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=75f0f4eb";
> -      stripLen = 1;
> -      extraPrefix = "src/3rdparty/";
> -      sha256 = "sha256-3aMcVXJg+v+UbsSO27g6MA6/uVkWUxyQsMD1EzlzXDs=";
> -    })
> +    ./patches/qtwebengine/0001-task_queue.py-add-jobclient.patch

Yeah, I agree. It isn't pretty either way.

I think my preferences would be:

1. Accept PR as-is, with patches going upstream so that we can update to whatever upstream does once it happens. This way we just have temporary maintenance burden.
2. Suck it up and live with the poor resource usage.
3. Maintain these patches out-of-tree forever.

But I'm not really sure how much of a problem the poor scheduling is. Also if you are happy to maintain these patches for a long time then worst case is that we rip them out if we don't want to maintain them in the future.

I would love to have more opinions here.
