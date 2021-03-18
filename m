From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lxml: fix build on darwin
Date: Thu, 18 Mar 2021 05:41:29 +0000
Message-ID: <116669.r614997619@nixpkgs.nixlore.dev>
In-Reply-To: <116669@nixpkgs.nixlore.dev>
References: <116669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116669#pullrequestreview-614997619
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The problem is setupinfo.py setting `_ldflags=['-isysroot', '']` and and some layer the empty string is omitted. It determines the location of the sysroot from the output of `xcrun --show-sdk-path`. This PR fixes it by adding an `xcrun` in the build environment that provides a valid path instead of the empty string, but it's also possible to patch the `_ldflags` out of `setupinfo.py` entirely and avoid the dependency. Either way works, but this requires less patching, so LGTM.

Reviewed-by: thefloweringash <thefloweringash@users.noreply.github.com>
