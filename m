From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 20:43:00 +0000
Message-ID: <124866.c850895999@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#issuecomment-850895999
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any flakes that don't depend on nixpkgs and if you don't want to depend on nixpkgs than just use flake-utils.

Have you seen https://github.com/divnix/nixpkgs.lib ?

I could rather see how these utilities can be implemented without any knowledge of `nixpkgs` without loosing their usefulness.

---

Can you cite a few real world use cases for stripping the system off the inputs?

Note, that there are fundamentally two ways of package sharing:

- overlays (optimize for closure size)
- packages (optimize for reproducability)

The second has a "work around" which turns it into a (more intricate) subsitute for overlays: the `input.x.follows` notation.

I have a sense that the motivation for stripping inputs is to promote the use of packages, and by extension the `input.x.follows` notation.

I think overlays are a very good and clean existing alternative that optimizes for closure size (and afaiuc @zimbatm also instantiation time!). I think we should rather promote the usage of overlays.

(Well, maybe there are also arguments against promoting overlays, we maybe should establish and record a generally accepted conclusion about this first. "Informational Conclusion RFC"?)

But I guess a few real world use cases will clarify this aspect further.
