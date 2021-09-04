From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: support permanent cmd args
Date: Sat, 04 Sep 2021 15:39:06 +0000
Message-ID: <115961.c912993529@nixpkgs.nixlore.dev>
In-Reply-To: <115961@nixpkgs.nixlore.dev>
References: <115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115961#issuecomment-912993529
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using a wrapper around the binary wrapper for brave has the advantage over straight up patching the binary wrapper as it allows flags to be customized declaratively within the wrapper hook since we are already using `wrapGAppsHook`, and it is trivial to implement the functionality of the patch here within the derivation if necessary.

However, the converse introduces difficulties because it retrieves data from an impure path which is hard to implement within the derivation itself. Furthermore, add flags directly to the wrapper establish a standardized interface for passing command line arguments across chromium browsers, as implemented in google-chrome* and *chromium.

What do you think?
