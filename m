From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Mon, 14 Aug 2023 17:18:31 +0000
Message-ID: <248496.c1677741986@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1677741986
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `grpc` failed `x86_64-darwin`: https://hydra.nixos.org/build/231544801/nixlog/1
> 
> I'm not sure how to resolve, maybe `-mmacosx-version-min=10.14` does the trick (@marsam?)

Set the deployment target to 10.13+. You may need to override `darwinMinVersion` in the stdenv.

The problem is clang has a hardcoded check for the OS version when using aligned allocations on Darwin even though libc++ has an implementation using `posix_memalign` that should work back to 10.6. The check is for 10.13 because that is when Apple shipped a libc++ with support for aligned allocations. Since nixpkgs is not using the system libc++, we can just lie to clang about the deployment target to work around the check.
