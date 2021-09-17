From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Fri, 17 Sep 2021 10:22:54 +0000
Message-ID: <138178.c921685761@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-921685761
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of missing/stppped nscd, applications fall back to doing resolution on their own - without some of the NSS modules. This is already an issue today, during nscd restarts, causing all sorts of weird transient issues.

As written in the previous comments, it's more likely we'll add that (additional) lookup path into glibc (instead of via LD_LIBRARY_PATH).

A glibc rebuild will cause all userspace processes to be restarted on a switch anyways - after that, processes run with the new glibc, that knows where to lookup NSS modules.

This PR should only cause a minor blip during switch to a new release past that commit, for the applications that will be restarted afterwards anyways.

I don't think we should gate nscd being enabled on stateVersion. stateVersion is something that is not supposed to be touched after installations, so it'll keep things broken for all existing installations.

If people keep want to use nscd, to work with old binaries they still can (and that's documented in the release notes), but it's outside the critical path for all NSS resolution.
