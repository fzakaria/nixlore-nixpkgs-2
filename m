From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Tue, 29 Nov 2022 21:12:25 +0000
Message-ID: <187032.c1331315459@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#issuecomment-1331315459
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This force-push changes the following:

* `python3Packages.hatch-requirements-txt`: init at 0.2.0
* `python3Packages.gradio`: 3.1.4 -> 3.11.0, migrate to hatchling, automate test selection

Gradio have now moved to pytest, which means i could steal the pytest hook i wrote for `shap` which automatically ignores failing network tests. I additionally expanded it to ignore tests that fail as a result of gradio upstream failing to upload certain test files to pypi. 

_Idea_: Should i generalize turn this pytest xfail hook into a a `checkInputs` hook like `pytestCheckHook`? I believe other maintainers would love to have something like this.

@ofborg build python3Packages.gradio
