From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jenkins-job-builder: fix jenkins authentication
Date: Wed, 13 Jul 2022 07:27:33 +0000
Message-ID: <181278.c1182863923@nixpkgs.nixlore.dev>
In-Reply-To: <181278@nixpkgs.nixlore.dev>
References: <181278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181278#issuecomment-1182863923
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I amended one commit to remove unneeded use of `|| exit 1`. They were added in an earlier revision (before making the PR) that used subshells. Now there are no subshells and the reloadScript runs with `set -e`, so no need for explicit error check.
