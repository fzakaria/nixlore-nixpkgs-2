From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-alertmanager: files owned by alertmanager:alertmanager are reset to root:root
Date: Mon, 09 Oct 2023 08:03:26 +0000
Message-ID: <259435.c1752518877@nixpkgs.nixlore.dev>
In-Reply-To: <259435@nixpkgs.nixlore.dev>
References: <259435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259435#issuecomment-1752518877
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 things going on here:

1. first of all, alertmanager runs via dynamicuser, and this means the `alertmanager` user only exists when the alertmanager service is running.
2. but there isn't much point in placing stuff directly in `/etc` for alertmanager. When you use the module, it will take the configuration you pass to the module and place it in `/tmp` in order to perform substitutions and then launch alertmanager with the output as the config file.

What exactly is the problem you are trying to solve here by placing stuff in `/etc`?
