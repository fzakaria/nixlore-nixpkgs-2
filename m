From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Thu, 16 Sep 2021 21:34:13 +0000
Message-ID: <136655.c921271302@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-921271302
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I'm just worried about the potential linking issues when mixing libstdc++ versions between the stdenv.cc and cuda-host-compiler. For older toolkits our hands are tied, but cudatoolkit.cc = stdenv.cc should be the most reliable combo when permissible.

(Hopefully someday once the gcc packaging is fully modularized, we can rewrap cudatoolkit.cc and stdenv.cc to use the same libstdc++)
