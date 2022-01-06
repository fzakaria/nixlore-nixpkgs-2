From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Thu, 06 Jan 2022 06:11:29 +0000
Message-ID: <153594.r845310413@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#pullrequestreview-845310413
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works as intended now :smile_cat: flakes use the existing store path, non-flakes filter parts over.

we've tried a bit whether we can `tryEval (storePath ...)`, but that's not possible. what we *can* do though is `getEnv "_" != ""` and use `storePath` if so, because `getEnv` will not fail in pure or restricted mode but simply return an empty string. we couldn't falsely detect that `storePath` is available, only that it isn't. do you think it's worth going for that too?
