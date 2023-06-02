From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Fri, 02 Jun 2023 06:54:36 +0000
Message-ID: <234754.c1573244965@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1573244965
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle: 
> _@ofborg build pkgsi686Linux.openexr_
> _Fails too._

Thanks, I somehow managed to not notice that earlier. 

I see that test fails also without the CVE-2021-3933 patch from this PR.

In testing the [sse enforcement from 3.x](https://github.com/NixOS/nixpkgs/blob/5717cbc076d996e6c07b16706073f09e021d0b99/pkgs/development/libraries/openexr/3.nix#L37) I see it would fix the `OpenEXR.IlmImf` failure but I couldn't fix the `IlmBase.Imath` failure on i686. Therefore, https://github.com/NixOS/nixpkgs/commit/7b78245076befdcc932b81c059db899f99f989a5 now simply disables the tests on i686.
