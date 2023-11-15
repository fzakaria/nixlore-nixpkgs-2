From: "defjaf" <defjaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Wed, 15 Nov 2023 07:31:10 +0000
Message-ID: <255923.c1811940241@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1811940241
X-GitHub-Login: defjaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in the similar [macOS `homebrew` version of the problem](https://github.com/jupyter/notebook/issues/6974#issue-comment-box), the “schema” issue is something of a red herring, I think (i.e., it’s a real problem, but it appears to be a symptom, rather than a cause). The main problem seems to be incorrect settings of Jupyter’s paths for this particular installation environment, resulting in a series of [UI issues that render some commands inaccessible](https://github.com/jupyterlab/jupyterlab/issues/14890). The problem with just seeing a Jupyter logo (or sometimes a completely blank page) can be solved, at least in the homebrew case, by clearing the browser cache. But the other problems remain. There is some [further discussion in this PR](https://github.com/jupyter/notebook/pull/7006).
