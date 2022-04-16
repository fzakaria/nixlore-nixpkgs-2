From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Sat, 16 Apr 2022 12:54:47 +0000
Message-ID: <155655.c1100657234@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1100657234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conversation in the guix ML also seems to lean towards keeping nscd around.

I'm still curious about how we can fix the issues we have with it right now:

 - DNS requests leaking network namespaces (think about the "separate wireguard network namespace" situation described in https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-757347201)
 - dependency on it very early in boot (https://github.com/NixOS/nixpkgs/pull/154928)
 - caching/reload problems and general instability in nscd itself (https://jameshfisher.com/2018/02/05/dont-use-nscd/)
 - the lack of alternatives, due to some problematic parts in the protocol (https://github.com/NixOS/nixpkgs/pull/124019#issuecomment-856890444)
