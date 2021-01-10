From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.19.0 -> 0.20.0
Date: Sun, 10 Jan 2021 16:00:15 +0000
Message-ID: <106928.c757499138@nixpkgs.nixlore.dev>
In-Reply-To: <106928@nixpkgs.nixlore.dev>
References: <106928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106928#issuecomment-757499138
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only idea I'd have to make this cleaner / easier to update would be, to not have to hard-code the `rev` in `-X ${t}/pkg/buildinfo.GitSHA=${rev}`.

Which could probably be done by using `git rev-parse ${version}`, if you still have `.git`, which you could have once https://github.com/NixOS/nixpkgs/pull/107322#pullrequestreview-564876830 lands with `fetchFromGitHub` (you'll need to fall back to `fetchgit` in the meantime).

That said, it might also make sense to just set the `rev` there as full-zeros, depending on what it's exactly used for — if it's only used to show it back to the user, then I feel like it's of little importance.

What do you think?
