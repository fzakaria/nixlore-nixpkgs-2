From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Sat, 28 Nov 2020 22:28:15 +0000
Message-ID: <105078.c735298727@nixpkgs.nixlore.dev>
In-Reply-To: <105078@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#issuecomment-735298727
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On darwin it gets stuck at
> 
> ```
> [1/0/5 built, 0.0 MiB DL] building python3.7-CoAPthon3-1.0.1 (pytestCheckPhase): ======================= 38 failed, 2 deselected in 2.36s =======================
> ```

I have seen this happen on x86 before I disabled the two failing tests. I think there's something wrong with the tear-down logic when tests fail.

Tests create some servers, which in turn create a bunch of threads. Maybe the failed tests leave behind some lingering [non-daemon threads](https://github.com/Tanganelli/CoAPthon3/blob/89d51737a9f95a0dbd113a27f4ba88fe6230859f/coapthon/server/coap.py#L50-L51) which prevent pytest to shut down properly.

In any case, since all these tests fail on darwin and they take more than 10 minutes I will just disable them.

I will try to contribute some fast and robust unit tests to both `coapthon3` and `py-air-control` projects. We can then invoke only the unit tests rather than these slow and brittle integration tests.
