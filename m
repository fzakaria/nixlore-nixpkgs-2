From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Thu, 11 Nov 2021 21:57:09 +0000
Message-ID: <145004.c966654280@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#issuecomment-966654280
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To-do:

- [ ] powerdns
- [ ] apache-airflow
- [ ] mastodon
- [ ] Documentation
- [ ] Release notes?

Some more things I thought about:

- `postPatch` is not really the right phase for running yarn. But I also don't want to override configurePhase, because yarn might be used to build a frontend to a project that needs the normal configurePhase. If anyone has a better idea, please comment.
- The whole workspace setup does make a difference in some cases, like uivonim, which has an increased closure size after this change.
- For now I still imitate the workspace-style output in mkYarnPackage, but maybe I could dramatically simplify it once more by getting rid of that. Package consumers might expect the output to have a certain layout though.
