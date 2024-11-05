From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 05 Nov 2024 20:17:39 +0000
Message-ID: <122608.c2458075729@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2458075729
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thank you for your reply!

> sry but I have limited interest in docker (the current infra covers my cases) and this clearly exceeds my skill. On a quick glance, this PR (`+7,235 −65`) seems to serve niche scenarii and I would think it's best if it lives outside nixpkgs. Even for you, so you remain in control of this complex code.

I appreciate that what the PR brings might not be of interest to you, or many casual users of containers, but for anyone deploying containers in production, with packages which have large dependency trees (often the case in dynamic languages like JS, python or ruby), the way packages are organised into layers by `streamLayeredImage` is a non-starter: I would not be able to convince anyone why has learned how to craft their Dockerfile's to minimise re-builds and speed up deploys to switch to building containers with nixpkgs' dockerTools. There is clearly a demand for improved layering strategies as evidenced by the tickets linked in the PR description, comments by others in the PR who are already using this solutions, or existence of projects like https://github.com/nlewo/nix2container. 

Besides, as mentioned by @roberth, the PR brings other desirable chanegs:

> This pr brings good changes, such as tests and a foundation for building smarter layering strategies. It would even fix a bug, https://github.com/NixOS/nixpkgs/issues/140908, so I think the priority should be to get this merged. 

Regarding size of the PR: at least half of it are tests (which should aid with maintenance), and a big chunk is a copy of existing [references-by-popularity](https://github.com/NixOS/nixpkgs/blob/53bbf1aae9d370819f28c356049ca28337da04b7/pkgs/build-support/references-by-popularity/closure-graph.py) package, which, as suggested by @roberth, would be removed ([see end of this comment](https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-841713944))

Regarding complexity, and maintenance, I would argue that instead asking me to take my code elswere, it would be more beneficial for the community to have me added as a co-maintainer of dockerTools (as [suggested](https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2198151858) by @roberth) which would increase teams capacity to review other related PRs (by now I know the code inside out). 

If I were to move this code to another repo, I'd still need to make some changes to dockerTools in order to allow me to inject layering code, since I wouldn't want to duplicate any of the functionality already present in dockerTools.
