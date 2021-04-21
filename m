From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Wed, 21 Apr 2021 07:38:06 +0000
Message-ID: <105002.c823848744@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-823848744
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand well, the arguments around a Fixed Output Derivation are the following.
- it accesses the internet and so we have no guarantee of what it could be doing. The way I understand things, mix only accesses hex and git urls, so not sure this is a real issue.
- it does not get rebuilt unless a sha256 is updated. This can create issues where breakage could be detected much later, until the sha256 is updated. If I understand well, this is mitigated by the fact that if there is a new mix, elixir, or hex version, things should be rebuilt and so potentially breakage could be detected earlier. The fact that things can break 'under your feet' is still a problem.
- It does not provide a dependency graph. The main disadvantage here is that any dependency update will cause all the dependencies to be downloaded and rebuilt. For bigger projects, this could be an issue. I do not have any data on how a small project would be affected.
- it does not depend on the unspecified mix.lock file. This could potentially change (not sure how often this has happened in the past) and therefore things might break.

There is disagreement around how much maintenance would actually be required to depend on the mix.lock format.
Potential solutions would be
- Rely on the current format, that would need a maintainer to step forward.
- Engage with the elixir team to define an api to interact with the mix.lock, potentially involving a cli.

Having a well defined API with mix could potentially mean that some funding might be requested to do the actual work of a mix-to-nix function.

Please let me know if I misrepresented or forgot anything.
