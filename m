From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Mon, 09 Oct 2023 09:38:02 +0000
Message-ID: <143820.c1752654864@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-1752654864
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to lend some support to this, even if maybe putting it in the stdenv for everybody is not the right place for it just yet.

I'm hitting cases where I want to spawn a large number of jobs each of which have a high degree of parallelism and a lot of memory usage within them, and a wide distribution in terms of the 'time taken to run'. Really, I want to start all of the top level jobs within a job server framework, and then let the inner jobs take tokens so that I don't hit an OOM situation. Something like this would be very useful if it were possible to opt into it. If I limit the top level parallelism, then utilization of the machine is limited. If I enlarge the machine, again, the overall utilization of the machine is not good.

Think of a top level job as ["A few long jobs" + "thousands of smaller"], each of which wanting a constant amount of RAM such that if you run multiple top level jobs (and allow them to use n-core parallelism) at once, you'll run out of RAM. If you limit to one top level job, your large machine spends the majority of its CPU time idle, since the thousands of smaller jobs complete reasonably fast leaving the few long running jobs going for a while before the next top-level job starts.

I'm finding that if I split the job up into derivation-per-piece-of-parallelism, I'm hitting limits like the fact that nix itself with the current implementation can only currently spawn something like 10 derivation builds per second, again resulting in a very poor wall clock time and CPU utilisation, and machine utilisation which does not scale with the size of the machine. 

As another point of reference, consider what happens when you end up with a very large number of small jobs. I'm having something on the order of 100k derivations. At 10/s (approx current nix limitation), with 1s-cpu-time each this means 10,000s (>2.5h) minimum wall clock to execute the jobs regardless of parallelism, where it could execute in 10 minutes if running under make on a 192 core machine. This is before you consider overheads like consulting the caches (and potentially generating a lot of traffic to cache.nixos.org if one is not careful). If I can instead split my derivations up into 10 jobs each of which running 10k processes, but allow this all to run in parallel without running out of RAM, that would be a good place to be.
