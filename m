From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: limit concurrent certificate generations
Date: Fri, 21 Jul 2023 10:56:28 +0000
Message-ID: <244511.c1645394869@nixpkgs.nixlore.dev>
In-Reply-To: <244511@nixpkgs.nixlore.dev>
References: <244511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244511#issuecomment-1645394869
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man It would be neat to have this ready for inclusion into 23.11, but if you'd like to explore the usage of `After=` chaining feel free to do so. If my code for assigning concurrency groups is useful for this, even better.
I just had to decide on an approach and chose the locking one, assuming it to be rather robust. I don't know how well service execution continues when a previous `After=` stage fails.

Regarding locking of the selfsign services, I honestly did not make any profiling measurements so far on how resource intensive these services are. I just decided to apply locking on all concurrent service stages that grow with the number of certificates, just to be on the safe side.
`minica` does some cryptographic computations which are at least not super trivial, so having a large number of them running concurrently might overload a system or at least impact other running services. On the other hand, as self-signing is a local process, there are no network latencies and waiting involved in the process. This makes the self-signing services run rather quickly, even when they're locked individually.

Let me know if you want to experiment with the `After=` chaining, I'll of course have a look on the results then.
