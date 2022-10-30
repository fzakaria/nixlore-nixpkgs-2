From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Sun, 30 Oct 2022 19:59:26 +0000
Message-ID: <198113.c1296338807@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1296338807
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, throwing an error if insecure and publicly known default credentials for an administration accounts are used is alright.

The problem is, no one does that. Grafana Helm chart uses default credentials, Grafana config uses default credentials. I haven't ever gotten an error because I haven't changed the default credentials. Usually you get a warning in deployment and in docs about it, and if you didn't pay attention and deployed something to production with default credentials - it's your problem.

Aside from the fact that we'd deviate in a big way, it would also make for a poorer UX. If I can spin up a container and be done with it, why would I use a NixOS module that forces me to change default secrets without giving me a choice, and arguably forces me to do secrets management (which is not only hard, but is also not officially supported by NixOS)?

I know I wouldn't appreciate the PR merged, because I'm currently using Grafana with default credentials (it is a private service). I know that this is not the best practice, but my first priority is getting stuff done, and I'd rather not be forced to manage secrets if I can avoid it. It is a real pain.

In my opinion, the fact that spinning up a service is done in a one-liner is a huge advantage, and forcing the "proper" way is not a great solution. I am strongly against silently changing the defaults and throwing an error with default configuration. I'd rather see a warning.

> We often diverge from upstream if there are good reasons like security and secure by default.

I think security should be made easy and transparent. There's a clear difference between us hardening systemd services and forcing a user to change credentials: the former doesn't require any involvement from the end user, and it's pretty well-documented and well-supported. If we can't figure out an easy to follow, easily discoverable, well-documented and in-your-face way to provision a service with the randomly generated secrets (like how, excuse me for an example from a completely different field, [Argo CD Helm chart does it](https://argo-cd.readthedocs.io/en/stable/getting_started/#4-login-using-the-cli) - then we shouldn't touch secrets at all. We don't even have a standardized way to handle secrets.
