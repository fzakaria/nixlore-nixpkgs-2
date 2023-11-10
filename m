From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Fri, 10 Nov 2023 17:28:21 +0000
Message-ID: <251465.c1806139021@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#issuecomment-1806139021
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good to me @gracicot However, I see that you have removed my patching system. This means we have no way to disable packages that will fail to build. Unless I'm missing something?

For now I would leave the failing packages as is. As far as I understood the patching system made it possible to ignore certain packages when attempting to install it, but it would simply result in CMake failing to find the packages in many projects since system packages are disabled by default when using vcpkg in manifest mode.

In the case where vcpkg cannot install a particular dependency, I think per project package overrides would be the way to go.
