From: "njaremko" <njaremko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby 2.x GC.enable_stats shouldn't be there
Date: Fri, 04 Nov 2022 02:50:16 +0000
Message-ID: <199444.c1302888838@nixpkgs.nixlore.dev>
In-Reply-To: <199444@nixpkgs.nixlore.dev>
References: <199444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199444#issuecomment-1302888838
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding the derivation to not use the rails express patches fixed the issue. I'm leaving the ticket open though because these patches shouldn't be enabled by default. People installing the default ruby derivation are expecting the same ruby everyone else is using, not a heavily patched version.
```
ruby_2_7.override { useRailsExpress = false; };
```
