From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 22 Dec 2022 20:20:13 +0000
Message-ID: <202526.c1363308188@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1363308188
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compile everything by default with SSE4.2 to gain free performance.

Was this assertion verified? How much are we talking?

Furthermore, do we have an idea of how popular or how unpopular the CPU generations left behind are with our users? I'm thinking mainly about server-ish hardware, e.g. inexpensive colocated server offers, re-purposed older computers. Desktop and laptops from Core i[0] and before are not really likely to be still in use, I suppose.

How likely are we to suddenly make NixOS unusable on someone's deployment?

Do we have a migration path to prevent activating a generation that can't be used on a incompatible hardware? It would be awkward if a remote system *that may not have proper remote console access* is updated and now suddenly can't run the software.

Shouldn't this go through an RFC beforehand?
