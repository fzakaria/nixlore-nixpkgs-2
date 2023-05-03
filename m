From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Wed, 03 May 2023 10:34:42 +0000
Message-ID: <228422.c1532799103@nixpkgs.nixlore.dev>
In-Reply-To: <228422@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#issuecomment-1532799103
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how we should compare the labels and re-register based on that, as it involves state.

The `.runner` contains the labels from registration-time, but I feel like there is a high probability the format of it will change in the future:
```bash
$ jq .labels /var/lib/gitea-runner/test/.runner
[
  "ubuntu-latest:docker://node:16-bullseye",
  "ubuntu-22.04:docker://node:16-bullseye",
  "ubuntu-20.04:docker://node:16-bullseye",
  "ubuntu-18.04:docker://node:16-buster"
]
```

---

Additionally, there are custom labels, that can be configured in the runner registration page.
They are a bit weird, IMHO.
https://blog.gitea.io/2023/03/hacking-on-gitea-actions/#what-is-the-difference-between-agent-labels-and-custom-labels-for-a-runner
Just mentioning for reference and not because we should do anything to handle them.
