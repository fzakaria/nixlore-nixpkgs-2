From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Thu, 08 Jul 2021 13:57:29 +0000
Message-ID: <129491.c876462792@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#issuecomment-876462792
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can confirm that removing the semicolon causes it to succeed when linking manually. I think this only works for PCL because its version of `FindFLANN.cmake` doesn't pass through the pkgconfig outputs directly, but rather just uses them as hints to a bunch of `find_path`/`find_library` calls.

In any case, yes this should be fairly easy to patch up.
