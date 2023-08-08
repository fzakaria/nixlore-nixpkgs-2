From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Tue, 08 Aug 2023 11:27:12 +0000
Message-ID: <232505.c1669434562@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1669434562
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have two different implementations for tackling this issue:
- #244511 using `flock` on groups of services to prevent them from running their script concurrently
- #246665 creates groups of `After=` systemd ordering restrictions to prevent them from activating concurrently

Now we need to decide on which of these approaches to finally adopt, refine, and then merge (for the `flock` case I still need to write tests, which I'd be willing to do).

TL;DR: I could probably live with both of them. While I find the wider concurrency limit enforcement of `flock` a bit preferrable, I'd agree with the choice the NixOS/acme maintainers team feels more comfortable about.

Below a broader discussion of some details and their implications (everything IMHO, feel free to disagree or correct):

## scope

With the `flock` solution, the concurrency limits are part of the main service script and thus are always enforced, no matter how the services are started.

With the `After` solution, the concurrency limits are only enforced for some ways of activating the services. The most important case of switch-to-configuration is covered reliably. What is not covered is the service activation via the renew timers. As these timers are randomly spread out over 24 hours by default, that is acceptable IMHO.
One case where the concurrency limits are not met as well is when manually starting the `acme-<domain>.service`s or `acme-finished*.target`s, as long as they've been successfully activated once. I've observed more concurrent lego processes running than the configured limit. In this case, we can of course discuss whether this is some deliberately-shooting-yourself-in-the-foot which does not need to be covered, but we at least better be aware of this.

## complexity

Personally, I see both implementations as similarly complex. The hard thing to understand is the creation of inter-service relationships from Nix code. In the case of the `flock` solution, the management of lock files blows up the code additionally, but IMHO does not include much complexity or moving parts.

This is the main part where you, the acme maintainers, need to decide what is more maintainable *to you*.

Both cases should be resilient against blocking service activation forever. With the `After=` solution, I manually checked the behaviour of systemd with failed referenced units. And for the `flock` solution, locks are automatically released when the script exits or crashes.

## visibility

As the `After=` approach utilises existing systemd machinery and puts the concurrency limitation outside of the actual service script execution, the service statuses more thoroughly reflects whether the actual service generation is running or not.
With the `flock` approach, services are `activating` even when they're still blocked on waiting for their lock. You'd need to check the journal to see what's going on.
