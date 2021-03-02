From: "thequicksort" <thequicksort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia fails to build on macos
Date: Tue, 02 Mar 2021 07:03:38 +0000
Message-ID: <114766.c788670191@nixpkgs.nixlore.dev>
In-Reply-To: <114766@nixpkgs.nixlore.dev>
References: <114766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114766#issuecomment-788670191
X-GitHub-Login: thequicksort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an extra data point: I just tried this on my MacOS Catalina machine (v10.15.6), and was able to install Julia okay. Through some digging, I found this issue with Julia failing to build due to GCC [1], so wonder if it's related to libtool (a dependency of GCC) not accounting for a Darwin major version change [2]? From what I understand, this would affect GCC on Big Sur . The good news is, I think they found the root cause and released a patch commit of GCC [3], the bad news is I don't think it's been incorporated into an official release patch branch.

[1] - https://github.com/JuliaLang/julia/issues/19588#issuecomment-266986703
[2] - https://gcc.gnu.org/bugzilla/show_bug.cgi?id=97865
[3] - https://gcc.gnu.org/git/gitweb.cgi?p=gcc.git;h=1352bc88a0525743c952197fb2db6e4f8c091cde
https://user-images.githubusercontent.com/14322653/109593607-1e931100-7ac6-11eb-9ce3-32874ae1cbe9.png
