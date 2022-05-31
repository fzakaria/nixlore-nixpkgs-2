From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Tue, 31 May 2022 18:37:55 +0000
Message-ID: <175510.c1142517293@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1142517293
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, `sip-build` is still calling qmake under the hood. The switch from qmake to cmake was for qt as a whole itself, but I don't think that extends to individual projects that make use of it. If I really wanted to change the build system to cmake, I'd have to do it in a way that upstream would accept, otherwise it'll just become an unmaintainable hacky mess.

I think the simpler solution is to figure out what `qmake` is missing and fix it. I'm sure this isn't the only qt6 project still making use of it.
