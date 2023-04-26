From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: fix build failure
Date: Wed, 26 Apr 2023 13:27:10 +0000
Message-ID: <227493.rc1177880409@nixpkgs.nixlore.dev>
In-Reply-To: <227493.rc1174666970@nixpkgs.nixlore.dev>
References: <227493@nixpkgs.nixlore.dev> <227493.rc1174666970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227493#discussion_r1177880409
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpdf/cmake_version.patch b/pkgs/applications/misc/xpdf/cmake_version.patch
> @@ -8,7 +8,7 @@ https://cmake.org/cmake/help/v3.10/command/cmake_minimum_required.html
>   #
>   #========================================================================
>   
> --cmake_minimum_required(VERSION 2.8.8)
> +-cmake_minimum_required(VERSION 2.8.12)

>This is too short to deserve a file. What about substituteInPlace?

Generally I prefer patches, because if they fail to apply you'll know. But in this case I guess a silently failing substituteInPlace will still lead to a noticeable build failure.
