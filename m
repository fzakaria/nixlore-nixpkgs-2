From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: argocd-autopilot: FATAL failed to build bootstrap manifests: failed running kustomization
Date: Sun, 29 May 2022 02:06:46 +0000
Message-ID: <174782.c1140359183@nixpkgs.nixlore.dev>
In-Reply-To: <174782@nixpkgs.nixlore.dev>
References: <174782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174782#issuecomment-1140359183
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/argoproj-labs/argocd-autopilot/issues/203

I think that is related to app URL, since I generally enforce it with `--app` flag I did not spot this bug until now.

Example:

```
argocd-autopilot repo bootstrap --repo https://github.com/user/repo --log-level debug --app "github.com/argoproj-labs/argocd-autopilot/manifests?ref=v0.2.5"
```

@bbigras could you please test with the command above? (NOTE: It will pull an old version to test, 0.2.5, just to make sure that it works).

Also, please make sure you are exporting GIT_TOKEN.

I will double-check if there is anything different between our expression and argocd-autopilot build scripts to make sure we are not breaking something.
