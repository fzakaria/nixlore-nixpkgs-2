From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Fri, 08 Sep 2023 08:06:28 +0000
Message-ID: <253708.c1711253953@nixpkgs.nixlore.dev>
In-Reply-To: <253708@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#issuecomment-1711253953
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing your experiences @wirew0rm :) its nice to hear!

We can add support for soapysdr's plugins in the wrapper by default, like what @jiegec did. I started a small cleanup in #253847 that wasn't related to this PR initially, but it is now an alternative to this PR.

I really don't like the closure increase that this PR adds by default without a way to decrease it without rebuilding GR. Also, this closure increase affects packages that use `gnuradioMinimal` - packages that use `gnuradio` as a dependency, and need not soapysdr plugins support, or search for soapysdr plugins in a different way.
