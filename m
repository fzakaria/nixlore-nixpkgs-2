From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 10:27:57 +0000
Message-ID: <198113.c1296888808@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1296888808
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People turned tons of IoT devices into a botnet by using default credentials in the past, e.g. https://en.wikipedia.org/wiki/Mirai_(malware) To me that's a clear indicator that if default credentials exist, people **will** forget to change those.

This is a problem, yes. I'd argue we don't have a good solution for that problem. I would also argue that a subpar solution would do more harm than good in this case, more on that later.

> If you don't care about secret management, you can still do `services.grafana.settings.security.admin_password = "foobar";`. Yes, it'll land in the Nix store, but it's still better than using credentials you can look up in the Internet.

Well, you can't, actually. Not if you are using Flakes AND Git. Because then your admin password is unencrypted and (presumably) publicly available.

> well, we **should** involve the end-user: in the end they should alter the default credentials upside_down_face

I disagree for the exact same reason you gave ealier. If default credentials exist, people **will** forget to change those. If the password has to be set, it **will** be set to an insecure password. If we care about user's security, then we shouldn't make it a user's problem to apply good security practices. Because security is ridiculously hard even for specialists: you can't expect users to make good decisions.


I think this is a much broader discussion than a simple change to one NixOS module. I think the first problem to be discussed is if we care about the user's security. If we do, then we should come up with a nice solution to provide it, such as generating a random reasonably secure password (like how Argo CD Helm chart which I've referred to earlier does it). This is currently impossible due to technical limitations, and I think those limitations should be first discussed on the organizational level.

To give a more concrete example, NixOS configs currently can be divided into 4 types: legacy + no-git, legacy + git, flakes + no-git, flakes + git. The no-git types aren't problematic: your credentials aren't public, so you don't care. legacy + git approach is a bit trickier: you can read credentials from a gitignored file. flakes + git, however, is a mess. I think it is pretty safe to say that flakes are the future, and it is my opinion that while flakes shouldn't enforce using git, there is a lot of value in doing so, both technical and, uhhh, "societal" (by that I mean, you can share configs and ask help easily, which is very valuable).

The problem with flakes + git approach is that the files that flake sees are scoped to a visible git repo: so no reading from the file outside of the git repo, no reading from a gitignored file. This means that you have to choose your poison:
1. Commit secrets to git unencrypted (horrible)
2. Run flakes with `--impure`, which is a hack and shouldn't be used when it can be helped
3. Do actual secrets management

As I already said, doing actual secrets management is hard. There is no native solution: there doesn't even exist a concept of "secrets" in Nix, actually. The closest thing we have is a `passwordFile` pattern, and it's a good solution, except that it is not enforced and there's no native way to take advantage of that. I believe the question of using systemd secrets is currently in discussion: that would be great, if we find a way to provision the secrets reasonably. Currently, though, I don't see Nix enforcing any secret management patterns, so I say we leave it as is until we can find out what we want to enforce and how.

Also: I don't believe there are NixOS modules that force you to change default credentials, right? It would be very inconsistent to make Grafana do that.
